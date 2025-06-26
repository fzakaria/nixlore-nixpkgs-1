From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 22:04:48 +0000
Message-ID: <420257.c3010287550@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#issuecomment-3010287550
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be in the camp of keeping it around as an upgrade path. With SDL3 very much a thing now more distros will push for dropping SDL1 which in turn puts pressure on packages upstream to upgrade. We could add a comment with a date in it so we can in some time see if any new users have popped up or not, and drop it if not?
