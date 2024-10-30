From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Wed, 30 Oct 2024 02:21:29 +0000
Message-ID: <352129.rc1821765244@nixpkgs.nixlore.dev>
In-Reply-To: <352129.rc1821677921@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.rc1821677921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1821765244
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -84,24 +84,19 @@ Some common issues when packaging software for Darwin:
> [...]
>    ```
>  
> -  The following is a list of Xcode versions, the SDK version in nixpkgs, and the attribute to use to add it. Generally, only the last SDK release for a major version is packaged (each _x_ in 10._x_ until 10.15 is considered a major version).
> +  The following is a list of Xcode versions, the SDK version in nixpkgs, and the attribute to use to add it. Generally, only the last SDK release for a major version is packaged.
>  
>    | Xcode version      | SDK version                                       | nixpkgs attribute |
>    |--------------------|---------------------------------------------------|-------------------|
> -  | Varies by platform | 10.12.2 (x86_64-darwin)<br/>11.3 (aarch64-darwin) | `apple-sdk`       |

I’ve added the `apple-sdk` reference to the same table entry as `apple-sdk_11` now that it’s not platform-specific; let me know what you think!
