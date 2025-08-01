From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkdown: init at 1.6.1
Date: Fri, 01 Aug 2025 14:42:48 +0000
Message-ID: <422160.c3144825928@nixpkgs.nixlore.dev>
In-Reply-To: <422160@nixpkgs.nixlore.dev>
References: <422160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422160#issuecomment-3144825928
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks suspiciously like it's trying to do network stuff. I'll modify my nixpkgs-review-gha to try building the BSDs to see if this is a darwin or a non-linux thing.

EDIT: Never mind, github actions doesn't have a BSD image. Oh well. I'll be conservative and mark it linux-only for now.
