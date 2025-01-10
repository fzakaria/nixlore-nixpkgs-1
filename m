From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Fri, 10 Jan 2025 15:37:44 +0000
Message-ID: <325545.r2542743803@nixpkgs.nixlore.dev>
In-Reply-To: <325545@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#pullrequestreview-2542743803
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The [build fails on darwin](https://github.com/eljamm/nixpkgs-reviewing-workspace/actions/runs/12712011801/job/35436634924#step:7:885) because onnxruntime is broken (https://github.com/NixOS/nixpkgs/pull/372517), but this PR looks good to me.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
