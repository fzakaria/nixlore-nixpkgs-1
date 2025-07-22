From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs CI is failling with "429 (Too Many Requests)."
Date: Tue, 22 Jul 2025 14:51:42 +0000
Message-ID: <329980.c3103169167@nixpkgs.nixlore.dev>
In-Reply-To: <329980@nixpkgs.nixlore.dev>
References: <329980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329980#issuecomment-3103169167
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered this during a routine system update at approximately 2025-07-22T07:45-07:00:

```
warning: error: unable to download 'https://api.github.com/repos/nixos/nixpkgs/tarball/3a05eebede89661660945da1f151959900903b6a': HTTP error 429

       response body:

       429: Too Many Requests; retrying in 320 ms
```
