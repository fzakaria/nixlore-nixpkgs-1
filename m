From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: use meilisearch_1_11 for stateVersion below 25.05
Date: Wed, 21 May 2025 15:27:25 +0000
Message-ID: <409336.c2898377312@nixpkgs.nixlore.dev>
In-Reply-To: <409336@nixpkgs.nixlore.dev>
References: <409336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409336#issuecomment-2898377312
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good, can you add a comment on why we are adding 1_11 separately (to enable users to export their data) and when we should remove it ? (After 25.11 is released, after that the experimental upgrade flag will be used)

Thank you for taking the time to contribute !
