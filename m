From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi - predicted wheel urls return error 404 and pypi.org resets connection
Date: Thu, 26 Sep 2024 08:31:57 +0000
Message-ID: <344218.c2376299168@nixpkgs.nixlore.dev>
In-Reply-To: <344218@nixpkgs.nixlore.dev>
References: <344218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344218#issuecomment-2376299168
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>error: builder for '/nix/store/85205mwmm5wvrpd87n7kdw032bqxijha-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl.drv' failed with exit code 35;
       last 6 log lines:
       > Trying to fetch with predicted URL: https://files.pythonhosted.org/packages/wheel/c/cffi/cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl
       > -#O#- #   #                                                                    curl: (22) The requested URL returned error: 404
       >
       > Predicted URL 'https://files.pythonhosted.org/packages/wheel/c/cffi/cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl' failed, querying pypi.org
       > curl: (35) Recv failure: Connection reset by peer
       >
       For full logs, run 'nix log /nix/store/85205mwmm5wvrpd87n7kdw032bqxijha-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl.drv'.

@dotlambda can you reopen this ?
