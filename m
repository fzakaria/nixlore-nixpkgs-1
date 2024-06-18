From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Tue, 18 Jun 2024 22:20:43 +0000
Message-ID: <320146.r2126663815@nixpkgs.nixlore.dev>
In-Reply-To: <320146@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#pullrequestreview-2126663815
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For the Darwin version I had some success by making sure the `autoPatchelfHook` was used only for Linux. That would also include the `runtimeDependencies` array.

Reviewed-by: RoGreat <RoGreat@users.noreply.github.com>
