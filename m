From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pulumiPackages: update
Date: Sun, 28 Sep 2025 11:24:02 +0000
Message-ID: <394166.c3342979193@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166#issuecomment-3342979193
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch @Trundle, are you still interested in maintaining these packages?
- [pulumi](https://github.com/NixOS/nixpkgs/blob/893eed259e93a35a586b2a1fa0b1fcbdeb6cfdd3/pkgs/by-name/pu/pulumi/package.nix#L140-L141)
- [pulumi-aws-native](https://github.com/NixOS/nixpkgs/blob/893eed259e93a35a586b2a1fa0b1fcbdeb6cfdd3/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix#L34-L37)
- [pulumi-azure-native](https://github.com/NixOS/nixpkgs/blob/893eed259e93a35a586b2a1fa0b1fcbdeb6cfdd3/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix#L39-L42)
- [pulumi-command](https://github.com/NixOS/nixpkgs/blob/893eed259e93a35a586b2a1fa0b1fcbdeb6cfdd3/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix#L33-L36)
- [pulumi-random](https://github.com/NixOS/nixpkgs/blob/893eed259e93a35a586b2a1fa0b1fcbdeb6cfdd3/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix#L23-L26)

If not, I can add a commit (or a separate PR) to update meta.maintainers. This PR has been hanging around for a while, and I’d like to proceed with other Pulumi-related updates.
