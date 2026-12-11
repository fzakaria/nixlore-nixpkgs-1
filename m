From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 13:20:45 +0000
Message-ID: <528046.rc4888252252@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.6d0d97dd3c89@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.6d0d97dd3c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4888252252
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211132045.gcv87barvdAP94Q8jQCNP3VI9QsRoLwo_z6wn8hjzco@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "raine";
> +    repo = "git-surgeon";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SeXHYZwhwvkYxFHW694Cp1VKKeehxgOdfKqShuPI7M4=";
> +  };
> +
> +  cargoHash = "sha256-PbhASsdDxmVcIzV+oHIbpX70zjSeNvkwGcbhQRi88rE=";
> +

I'd like to see the `SKILL.md` file installed in the correct location.
```suggestion

  nativeBuildInputs = [ installAgentSkills ];
  
```
