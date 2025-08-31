From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel, bazel_7: move to pkgs/by-name/ba/
Date: Sun, 31 Aug 2025 14:09:45 +0000
Message-ID: <375056.c3240172100@nixpkgs.nixlore.dev>
In-Reply-To: <375056@nixpkgs.nixlore.dev>
References: <375056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375056#issuecomment-3240172100
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed files were only used by bazel 5&6 but not by bazel 7.
Can return them back as still unused code if that's preferred
