From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sat, 24 Feb 2024 15:09:36 +0000
Message-ID: <283123.c1962397088@nixpkgs.nixlore.dev>
In-Reply-To: <283123@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#issuecomment-1962397088
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the commit guideline states that the first part of the commit message before the colon should be an attribute name which `Ada` is not. Try picking something sensible where possible e.g. `gnatprove: rename from …`, `gnatPackages: move into …`…
