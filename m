From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] teleport: mark as insecure
Date: Thu, 12 Jun 2025 15:57:38 +0000
Message-ID: <416179.r2921790899@nixpkgs.nixlore.dev>
In-Reply-To: <416179@nixpkgs.nixlore.dev>
References: <416179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416179#pullrequestreview-2921790899
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving this more or less. However, if the result is teleport missing important security fixes, should we mark it as insecure rather than broken? Perhaps with an explanatory comment that versions including the fixes can not be compiled with Go toolchains available in the 24.11 branch.

Reviewed-by: justinas <justinas@users.noreply.github.com>
