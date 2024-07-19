From: "yash-garg" <yash-garg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termsnap: init at 0.3.0
Date: Fri, 19 Jul 2024 20:35:30 +0000
Message-ID: <327997.c2240067670@nixpkgs.nixlore.dev>
In-Reply-To: <327997@nixpkgs.nixlore.dev>
References: <327997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327997#issuecomment-2240067670
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for addressing the review feedback so promptly, @Yash-Garg, much appreciated.
> 
> A few more things:
> 
> 1. Please add yourself to the [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) in a separate single commit. For an example see [ac189de](https://github.com/NixOS/nixpkgs/commit/ac189de1e50472903ab82a43880953130b3d500b).
>    For more details please refer to [Commit conventions in CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) and the [Nixpkgs maintainers README](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)
> 2. Squash all existing commits into a single one with the message `termsnap: init at 0.3.0`
> 3. Make sure that the commit adding you to the maintainers list comes before the commit that adds the new termsnap package
> 
> Hopefully I've been able to explain well what is needed to follow nixpkgs' best practices, if not please ask me to clarify 🙂

Thanks, made the required changes.
