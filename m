From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 10:43:48 +0000
Message-ID: <425378.r3019751249@nixpkgs.nixlore.dev>
In-Reply-To: <425378@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378#pullrequestreview-3019751249
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

the approach of using `makeWrapper` instead of binary wrapper and specifying `PYTHONPATH` looks good to me, I approve this however I'd like to hear what other reviewers think about this change

Reviewed-by: 2hexed <2hexed@users.noreply.github.com>
