From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add `installCheckPhase`
Date: Mon, 16 Oct 2023 21:26:16 +0000
Message-ID: <261429.r1680987808@nixpkgs.nixlore.dev>
In-Reply-To: <261429@nixpkgs.nixlore.dev>
References: <261429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261429#pullrequestreview-1680987808
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With this PR I was able to initiate execution of unit tests of a PHP project. In other words by setting `doInstallCheck = true; installCheckPhase = "...";` I could test the code I am packaging. Since the changes are quite minimal, easy to understand, and improve `buildComposerProject` by allowing test execution, I approve this PR.

Reviewed-by: lorenzleutgeb <lorenzleutgeb@users.noreply.github.com>
