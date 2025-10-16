From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Oct 2025 16:13:08 +0000
Message-ID: <373790.c3411640188@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-3411640188
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +  postInstall = ''
> +    chmod +x $out/bin/{bubblejail,bubblejail-config}
> +  '';

There is a 3rd executable called `bubblejail-helper` that should also be set as executable. It is usually located at `/usr/lib/bubblejail/bubblejail-helper`.
