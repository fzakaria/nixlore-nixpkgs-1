From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OneTagger
Date: Tue, 09 Jan 2024 13:47:51 +0000
Message-ID: <278392.c1883078994@nixpkgs.nixlore.dev>
In-Reply-To: <278392@nixpkgs.nixlore.dev>
References: <278392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278392#issuecomment-1883078994
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The client part used PNPM for the lockfile, which is not really feasible to package at the moment. Maybe if we generated a normal `package-lock.json` it would be fine, but all these lockfiles can pollute nixpkgs itself.
