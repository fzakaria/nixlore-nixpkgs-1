From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Sun, 31 Dec 2023 19:02:12 +0000
Message-ID: <267064.r1799684222@nixpkgs.nixlore.dev>
In-Reply-To: <267064@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#pullrequestreview-1799684222
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the program coredumps :( 
```
./result/bin/bitbox       

(bitbox:118158): Gtk-WARNING **: 19:50:42.895: Unable to locate theme engine in module_path: "adwaita",
Cannot mix incompatible Qt library (5.15.11) with this library (5.15.10)
[1]    118158 abort (core dumped)  ./result/bin/bitbox
```

Why are you adding all the udev rules shouldn't they be in the upstream project?
