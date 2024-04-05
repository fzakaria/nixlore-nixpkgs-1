From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Fri, 05 Apr 2024 03:38:16 +0000
Message-ID: <296713.c2038799731@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#issuecomment-2038799731
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just installed current version of etlegacy from nixpgks and noticed there are 2 diffrent etl and etlded binaries the one without `.arch` prefix and with them

Is that a problem? The non arch version is just a wrapper. https://github.com/NixOS/nixpkgs/pull/296713/files#diff-8d02616a7b0d001fe6baa69fa8e47281ab841736dc6d5f04768c7bcb6fe9a13fR96
