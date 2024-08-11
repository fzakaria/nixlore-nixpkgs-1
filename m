From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Sun, 11 Aug 2024 03:51:03 +0000
Message-ID: <323381.c2282394412@nixpkgs.nixlore.dev>
In-Reply-To: <323381@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#issuecomment-2282394412
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `env -i ldd` is complaining about these two files:
```
results/quickgui/app/lib/libwindow_size_plugin.so
	libflutter_linux_gtk.so => not found
results/quickgui/app/lib/liburl_launcher_linux_plugin.so
	libflutter_linux_gtk.so => not found
```
