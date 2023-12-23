From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphite-gtk-theme does not create all themes
Date: Sat, 23 Dec 2023 02:25:56 +0000
Message-ID: <276115.c1868177068@nixpkgs.nixlore.dev>
In-Reply-To: <276115@nixpkgs.nixlore.dev>
References: <276115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276115#issuecomment-1868177068
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @romildo
The different "names" of themes are given by `-n` argument on `install.sh` script of Graphite. Currently the non-rimless theme (dark) appears like:
![image](https://github.com/NixOS/nixpkgs/assets/83867734/a95b38c4-bf75-4baa-aef7-23a85e338d7d)

while the rimless theme appears like:
![image](https://github.com/NixOS/nixpkgs/assets/83867734/fa18d53e-1f62-4c50-9bd4-470f7e82eeef)

So, it is not only a reduced pixel size, but it is a deletion of that white edge from GTK windows.

I will try to use `override`.
