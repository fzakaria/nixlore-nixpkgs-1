From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetebase: init at 0.5.6
Date: Tue, 09 Jan 2024 17:08:55 +0000
Message-ID: <261255.r1811580825@nixpkgs.nixlore.dev>
In-Reply-To: <261255@nixpkgs.nixlore.dev>
References: <261255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261255#pullrequestreview-1811580825
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see if the darwin build can be fixed easily. Otherwise `broken = stdenv.isDarwin`.
