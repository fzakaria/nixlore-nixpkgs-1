From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 16:07:44 +0000
Message-ID: <288443.c1946423913@nixpkgs.nixlore.dev>
In-Reply-To: <288443@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#issuecomment-1946423913
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the kind words and the suggestions! I've replied to your comments and made changes where necessary.

I've also added some more options so now an option exists for every documented environment variable. I think I will still keep the `extraEnv` option in case Broadcast Box adds new options in the future.

I tried testing the WebRTC-over-TCP functionality but no matter what I set `TCP_MUX_ADDRESS` to, I get "address already in use". I'm assume this is user-error rather than a problem with the NixOS module or Broadcast Box, but I'd be interested to hear if you experience the same issue.

I've changed the wording of port options so that, rather than mentioning in every port option that random ports will not open the firewall, the `openFirewall` option now just a sentence warning that randomly assigned ports will not be opened. Hope this is ok.

Once again, thanks for the help and I look forward to hearing your feedback.
