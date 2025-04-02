From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `torch.compile` fails because it does not find `ldconfig -p`
Date: Wed, 02 Apr 2025 17:33:14 +0000
Message-ID: <320854.c2773261848@nixpkgs.nixlore.dev>
In-Reply-To: <320854@nixpkgs.nixlore.dev>
References: <320854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320854#issuecomment-2773261848
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any updates on this issue?

Cf. https://github.com/NixOS/nixpkgs/issues/320854#issuecomment-2191745371, we had updated the patch for removing the `ldconfig` hack. I don't remember if we had solved the other issue, kindly report it separately if it still reoccurs, including the revision info and a check for duplicate issues 🙏🏻 

> ImportError: cannot import name 'get_cuda_version_key' from 'triton.common.backend'

The other issue being this^^^ Also used to be addressed by the same triton patch
