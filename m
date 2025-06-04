From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfaketime: 0.9.10 -> 0.9.11
Date: Wed, 04 Jun 2025 22:31:10 +0000
Message-ID: <412913.c2941776550@nixpkgs.nixlore.dev>
In-Reply-To: <412913@nixpkgs.nixlore.dev>
References: <412913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412913#issuecomment-2941776550
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `libfaketime` on darwin:
```
# Begin functests/test_exclude_mono.sh
# PLATFORM=mac
out= When not faking monotonic time, timestamps should be different ref= - bad
# functests/test_exclude_mono.sh summary: 0 succeeded, 1 failed
testframe.sh: error: functests/test_exclude_mono.sh run exit_status=1!
# End functests/test_exclude_mono.sh - BAD
