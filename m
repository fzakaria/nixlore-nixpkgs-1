From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.14.0-1.25074.7 -> 4.14.0-2.25120.5
Date: Wed, 12 Mar 2025 20:11:26 +0000
Message-ID: <388037.rc1992222988@nixpkgs.nixlore.dev>
In-Reply-To: <388037.patch.42c798633fca@nixpkgs.nixlore.dev>
References: <388037@nixpkgs.nixlore.dev> <388037.patch.42c798633fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388037#discussion_r1992222988
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
> @@ -1,10 +1,4 @@
>  [
> -  {
> -    "pname": "dotnet-format",
> -    "version": "7.0.360304",
> -    "hash": "sha256-TuhZIhearocl702hLzGJCcRd8+RWoI4tDY02Bf6Lus8=",
> -    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/dotnet-format/7.0.360304/dotnet-format.7.0.360304.nupkg"
> -  },

if you revert this
