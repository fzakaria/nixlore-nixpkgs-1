From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-kbptr: 0.2.3 -> 0.3.0
Date: Sat, 05 Apr 2025 17:10:37 +0000
Message-ID: <396380.c2780964824@nixpkgs.nixlore.dev>
In-Reply-To: <396380@nixpkgs.nixlore.dev>
References: <396380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396380#issuecomment-2780964824
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I edited my commit to add the `mesonFlags = [ "-Dopencv=enabled" ];` I forgot, which is required to enable the new `floating` feature :)
