From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] various: remove code for macOS < 11
Date: Sun, 05 Jan 2025 20:47:26 +0000
Message-ID: <370995.c2571746573@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995#issuecomment-2571746573
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No dependency, but also no worries, I can churn through the builds myself :)

Moved `_7zz` out in an attempt to reduce the rebuild count; will PR that to `staging` if it works.
