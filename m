From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Thu, 20 Jun 2024 08:24:31 +0000
Message-ID: <320597.c2180105636@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2180105636
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.11 execnet also seems to dislike this (fixed by disabling the tests)

```
python3.11-execnet> testing/test_basics.py::test_io_message[gevent-sys.executable] PASSED    [ 52%]                                                                                                                          
python3.11-execnet> testing/test_basics.py::test_io_message[gevent-pypy3] SKIPPED (no pypy3                                                                                                                                  
python3.11-execnet> found)                                                                   [ 53%]                                                                                                                          
python3.11-execnet> testing/test_basics.py::test_exectask[gevent] PASSED                     [ 54%]                                                                                                                          
python3.11-execnet> testing/test_basics.py::TestPureChannel::test_factory_create[gevent] PASSED [ 54%]                                                                                                                       
python3.11-execnet> testing/test_basics.py::TestPureChannel::test_factory_getitem[gevent] PASSED [ 55%]                                                                                                                      
python3.11-execnet> testing/test_basics.py::TestPureChannel::test_channel_timeouterror[gevent] Fatal Python error: Segmentation fault       
```
