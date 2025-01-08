From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-cmd: init at 0.2a0
Date: Wed, 08 Jan 2025 16:32:19 +0000
Message-ID: <359379.c2578112030@nixpkgs.nixlore.dev>
In-Reply-To: <359379@nixpkgs.nixlore.dev>
References: <359379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359379#issuecomment-2578112030
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR to use `buildPythonPackage` instead of `buildPythonApplication` as per the discussion in #344746 and #372171
