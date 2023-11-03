From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: talosctl go vendor FOD fails to assemble with go 1.20, worked with 1.19
Date: Fri, 03 Nov 2023 11:31:21 +0000
Message-ID: <264127.c1792279302@nixpkgs.nixlore.dev>
In-Reply-To: <264127@nixpkgs.nixlore.dev>
References: <264127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264127#issuecomment-1792279302
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to pin it to `buildGo120Module`.
