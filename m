From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zluda: remove redundant cargoHash
Date: Sat, 25 Jan 2025 07:59:01 +0000
Message-ID: <376604.r2573958148@nixpkgs.nixlore.dev>
In-Reply-To: <376604@nixpkgs.nixlore.dev>
References: <376604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376604#pullrequestreview-2573958148
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a specific reason we are vendoring the lockFile here? `fetchCargoVendor` doesn't work here?
