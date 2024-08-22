From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.30.2 -> 1.31.0
Date: Thu, 22 Aug 2024 11:16:44 +0000
Message-ID: <334417.r2254233438@nixpkgs.nixlore.dev>
In-Reply-To: <334417@nixpkgs.nixlore.dev>
References: <334417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334417#pullrequestreview-2254233438
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Pressing the hold-button here. The apiserver fails with:
![image](https://github.com/user-attachments/assets/79a66dcb-1f44-455d-b6f3-50dc5c660404)

when I run the tests locally. It looks like the tests passes on the CI, not sure why.

**EDIT:** I see the tests _do_ fail on the CI as well, it just doesn't block the PR.
