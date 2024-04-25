From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 25 Apr 2024 05:11:24 +0000
Message-ID: <303286.c2076368142@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2076368142
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **Ruby**
  No blockers. 
  I wanted make [Ruby 3.2 the default](https://github.com/NixOS/nixpkgs/pull/289621), I think it's quite safe but I didn't have the time to fully test it.

- **Node.js**
  No blockers
  `master` now has Node.js [v22.0.0](https://github.com/nodejs/node/tree/v22.0.0), and I removed [v21.7.3](https://github.com/nodejs/node/tree/v21.7.3) since it was going to EOL during the 25.05 release
  
- **Bazel**
  No blockers

- **PostgreSQL**
  No blockers for PostgreSQL

---
This is my [last involvement with NixOS](https://github.com/NixOS/nixpkgs/pull/306702), so I wish you a very successful 24.05 release.
