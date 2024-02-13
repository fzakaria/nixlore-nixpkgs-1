From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.3.0
Date: Tue, 13 Feb 2024 20:32:14 +0000
Message-ID: <287858.rc1488538874@nixpkgs.nixlore.dev>
In-Reply-To: <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
References: <287858@nixpkgs.nixlore.dev> <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287858#discussion_r1488538874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      flexibility to reports with filters, and to have better UX with the distribution by a single executable.
> +    '';
> +    downloadPage = "https://github.com/2e3s/awatcher/releases";
> +    homepage = "https://github.com/2e3s/awatcher";
> +    license = licenses.mpl20;
> +    mainProgram = "awatcher";
> +    maintainers = [ maintainers.aikooo7 ];
> +  };

```suggestion
    maintainers = [ maintainers.aikooo7 ];
    platforms = platforms.linux;
  };
```
because the Darwin build fails.
