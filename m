From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Sun, 24 Dec 2023 10:54:16 +0000
Message-ID: <272088.c1868488537@nixpkgs.nixlore.dev>
In-Reply-To: <272088@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#issuecomment-1868488537
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The eval error seems to be due to the use of `override` instead of `overrideAttrs`. While figuring this out i made some other changes that i think you'll like:

Oh right, thanks... and sorry for forgetting about this PR, the last days have been rather whelming  :sweat: 

FWIW, I opened #273158 some time ago, which also did the conversion to a scope, but it's been sitting around with no review (and same for the other PR whose branch it's based on)
