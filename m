From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meg: init at 0.3.0
Date: Tue, 02 Apr 2024 11:59:20 +0000
Message-ID: <284885.r1973563260@nixpkgs.nixlore.dev>
In-Reply-To: <284885@nixpkgs.nixlore.dev>
References: <284885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284885#pullrequestreview-1973563260
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
=> cat hosts                                                                        
http://example.com                                                                                                
https://example.com                                                                                               
http://example.net                                                                                                
                
=> cat paths                                                                                                                                                                                              
/robots.txt                                                                                                       
/.well-known/security.txt                                                                                         
/package.json

=> ./result/bin/meg                                                                                               

=> tree ./out                                                                                                     
./out
├── example.com
│   ├── 0783095f9e3e46e24f4b0255767cb2337147fdac
│   ├── 13000f63d1e49ff0be6a4b32821739cd6cd675db
│   ├── 2104e5a4760431fa2f0f6d9c024b97a0b42b0449
│   ├── 233aec3439bccff4502d8d994d098b1d0a46f32a
│   ├── 4db2b404bcc24f8c71ff78ff9b7c31f193783d3b
│   ├── 4fad10703b36274916525350d53ae156e3507078
│   ├── 6f9283e765e916cacf0ccd8db7abb3fcaf56df2d
│   ├── 99f4a379a2a1f725c7eaa465ef898cc07bc6035c
│   ├── ae32be039d12ca7b5b6687c7c0c9535f40a90d3e
│   ├── defefc63f2f44de59c45436a31681b7438cdeeb4
│   └── fdd48a930da0b019585b04dee7afec0d3eb0a48c
├── example.net
│   ├── 01ef499789ad0ac4382934a62e56dcfacf0a002c
│   ├── 070871581d9188929593072e27e4076faa9a2b0b
│   ├── 2b4fbce366c20078cdaa7563b7e8b8912a061d55
│   ├── 40ab07ec1d9b390e3987181f63eb0d1fb344e696
│   ├── 54cbdf78c0205c1c05903d8f5add4c95d47f1237
│   ├── 727cf85f301cf34dc29a6dfe79e1f9aa4ca149bd
│   ├── 7c69a9cba1658a4eefd036a049594856f9afd67c
│   └── f104ccb6e2395ad1212438ea7e9c8dc817cbbd4b
└── index
```

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>
