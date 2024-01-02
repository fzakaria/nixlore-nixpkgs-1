From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh: 0.35.0 -> 0.36.0
Date: Tue, 02 Jan 2024 15:24:12 +0000
Message-ID: <275037.c1874167381@nixpkgs.nixlore.dev>
In-Reply-To: <275037@nixpkgs.nixlore.dev>
References: <275037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275037#issuecomment-1874167381
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Warning: a test defined in passthru.tests did not pass

Confirmed that nixosTests.phosh previously succeeded, but fails with this PR. We shouldn't merge this. Not sure when I'll get time to diagnose this, but let's use this PR to track that.
