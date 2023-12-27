From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuner: reorder gst plugins, add glib-networking; fix runtime
Date: Wed, 27 Dec 2023 13:31:14 +0000
Message-ID: <277106.c1870309885@nixpkgs.nixlore.dev>
In-Reply-To: <277106@nixpkgs.nixlore.dev>
References: <277106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277106#issuecomment-1870309885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib-networking is already provided by one of the dependencies via the propagatedBuildInputs. the ordering of plugins doesn't seem to matter and the `tuner` app works or not works somewhat non-deterministically.
