From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.instrument-control: 0.9.3 -> 0.9.4
Date: Tue, 28 Jan 2025 00:16:02 +0000
Message-ID: <377444.r2576809315@nixpkgs.nixlore.dev>
In-Reply-To: <377444@nixpkgs.nixlore.dev>
References: <377444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377444#pullrequestreview-2576809315
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Failure Summary:

  ..ent-control-0.9.4/x86_64-pc-linux-gnu-api-v59/pp_close.cc-tst  pass    2/3
                                                (expected failure) XFAIL   1
  ..ment-control-0.9.4/x86_64-pc-linux-gnu-api-v59/pp_ctrl.cc-tst  pass    1/2
                                                (expected failure) XFAIL   1
  ..ment-control-0.9.4/x86_64-pc-linux-gnu-api-v59/pp_data.cc-tst  pass    1/2
                                                (expected failure) XFAIL   1
  ..t-control-0.9.4/x86_64-pc-linux-gnu-api-v59/pp_datadir.cc-tst  pass    1/2
                                                (expected failure) XFAIL   1
  ..ment-control-0.9.4/x86_64-pc-linux-gnu-api-v59/pp_stat.cc-tst  pass    1/2
                                                (expected failure) XFAIL   1

Summary:

  PASS                              174
  FAIL                                0
  XFAIL (expected failure)            5

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
