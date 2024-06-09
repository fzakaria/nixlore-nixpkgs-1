From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sun, 09 Jun 2024 15:39:51 +0000
Message-ID: <315409.rc1632326000@nixpkgs.nixlore.dev>
In-Reply-To: <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1632326000
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://ossia.io/score/about.html";
> +    description = "A sequencer for audio-visual artists, designed to enable the creation of interactive shows, museum installations, intermedia digital artworks, interactive music and more";
> +    # TODO: this should work for darwin too
> +    platforms = platforms.linux;
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ minijackson jcelerier ];

alphabetically sorted:

```suggestion
    maintainers = with maintainers; [ jcelerier minijackson ];
```
