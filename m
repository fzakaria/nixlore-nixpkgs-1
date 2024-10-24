From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Thu, 24 Oct 2024 10:20:01 +0000
Message-ID: <348479.r2392035398@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#pullrequestreview-2392035398
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your first commit which updates the package also copies the package to `by-name`, your second add maintainer commit makes unrelated changes to the package and removes the previous commit's `by-name` addition, and the 3rd move to `by-name` commit looks good.

Please fix the first two commits, or squash everything to one commit on the last resort.
