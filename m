From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.9.1 -> 2.0.0
Date: Sun, 06 Oct 2024 04:38:14 +0000
Message-ID: <343413.c2395290984@nixpkgs.nixlore.dev>
In-Reply-To: <343413@nixpkgs.nixlore.dev>
References: <343413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343413#issuecomment-2395290984
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `staging` because OpenJDK 22 is  being removed as it is end-of-life. The 21 pin should remain if possible, or otherwise be replaced with a 23 pin on `staging`.
