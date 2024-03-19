From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchmetrics: 1.3.1 -> 1.3.2
Date: Tue, 19 Mar 2024 12:32:53 +0000
Message-ID: <296911.c2007059325@nixpkgs.nixlore.dev>
In-Reply-To: <296911@nixpkgs.nixlore.dev>
References: <296911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296911#issuecomment-2007059325
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



       > FAILED tests/test_pipeline.py::test_feature_union_parallel - joblib.externals.loky.process_executor.BrokenProcessPool: A task has failed...
       > FAILED utils/tests/test_parallel.py::test_configuration_passes_through_to_joblib[loky-2] - joblib.externals.loky.process_executor.BrokenProcessPool: A task has failed...

x86_64-darwin; not sure about the hydra status, because it's been reporting failed dependencies for a while: https://hydra.nixos.org/build/252651864
