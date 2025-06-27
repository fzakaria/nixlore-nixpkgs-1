From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Fri, 27 Jun 2025 14:13:46 +0000
Message-ID: <419274.c3013225348@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3013225348
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without logs from postgres I have no idea what to do. Sounds to me like sqlite is not production ready.

Since it happens with both databases it does not seem to be a sqlite issue.  

See [this comment here](https://github.com/paperless-ngx/paperless-ngx/discussions/9920#discussioncomment-13381685):
> The granian process worker seems to lock up in certain conditions, and logging out seems to trigger it somewhat more often than other stuff.
