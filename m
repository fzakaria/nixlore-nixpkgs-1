From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 13 Jun 2024 18:50:36 +0000
Message-ID: <319591.rc1638736050@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1638736050
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17475,6 +17475,15 @@
> [...]
> +  repomaa = {
> +    name = "Joakim Repomaa";
> +    email = "nixpkgs@pimeys.pm";
> +    github = "repomaa";
> +    githubId = 1074324;
> +    keys = [{
> +      fingerprint = "F0AF 1CE3 4733 B223 17A8  937D 0555 7F53 CD3C 6458";
> +    }];

- [x] Verified `githubId`: https://api.github.com/user/1074324
- [x] Verified gpg key: `gh api /users/repomaa/gpg_keys | jq '.[0].raw_key' -r | gpg --show-keys`

:+1: 

Could you put this in another commit with the message `maintainers: add repomaa`?
