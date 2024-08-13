From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Tue, 13 Aug 2024 20:36:29 +0000
Message-ID: <334274.r2236411199@nixpkgs.nixlore.dev>
In-Reply-To: <334274@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#pullrequestreview-2236411199
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this only build for `amd64`? I ask because the kata-images are only downloaded for `amd64`. Can/should this be reflected in `meta.platforms` somehow or can we also make this work on `aarch64`?
