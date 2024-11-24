From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Sun, 24 Nov 2024 09:50:49 +0000
Message-ID: <357718.r2456665367@nixpkgs.nixlore.dev>
In-Reply-To: <357718@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#pullrequestreview-2456665367
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution, code mostly LGTM, just a few nits below.

Also there's a  `gen` binary (which crashes but that's probably because I don't have any cloudquery data) and probably has a too generic name, consider renaming it to `cloudquery-gen`.
