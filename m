From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: fix service reload to restart
Date: Sat, 22 Jun 2024 18:55:38 +0000
Message-ID: <321673.c2184155062@nixpkgs.nixlore.dev>
In-Reply-To: <321673@nixpkgs.nixlore.dev>
References: <321673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321673#issuecomment-2184155062
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, having a short disruption in the api-server service is not a big deal. It would normally have very little impact on customer/end user facing services, which is what really matters. At least in my book :)
