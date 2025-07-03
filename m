From: "interdependence" <interdependence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backrest: SSH executable not found when adding a repo
Date: Thu, 03 Jul 2025 20:13:44 +0000
Message-ID: <422004.c3033504682@nixpkgs.nixlore.dev>
In-Reply-To: <422004@nixpkgs.nixlore.dev>
References: <422004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422004#issuecomment-3033504682
X-GitHub-Login: interdependence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backrest as packaged will use restic if it is already in PATH (i.e. installed from Nixpkgs), otherwise it downloads its own version at runtime, in which case wrapping restic with openssh will not solve this.
