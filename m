From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Sun, 17 Nov 2024 05:44:10 +0000
Message-ID: <327052.c2480935475@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2480935475
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sample of the error on `acl2` which is an OOM:
```
acl2> Making /nix/store/fv4zgiiwmnwjbyf9dfy2779nizhlajbd-acl2-8.5/share/acl2/books/projects/rp-rewriter/meta/equal-meta.cert on 17-Nov-2024 05:15:28.658                                                                                                                                                     
acl2> workxxx.y86.cert.1046041183.SH: line 26: 86401 Killed                  ( /nix/store/fv4zgiiwmnwjbyf9dfy2779nizhlajbd-acl2-8.5/share/acl2/saved_acl2 < 'workxxx.y86.cert.1046041183.LISP' 2>&1 ) >> 'y86.cert.out'                                                                                      
acl2> ls: cannot access 'y86.cert': No such file or directory                                                                                                                                                                                                                                                
acl2>                                                                                                                                                                                                                                                                                                        
acl2> **CERTIFICATION FAILED** for /nix/store/fv4zgiiwmnwjbyf9dfy2779nizhlajbd-acl2-8.5/share/acl2/books/models/y86/y86-basic/y86/y86.lisp        
```
