From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Thu, 23 Jan 2025 10:14:23 +0000
Message-ID: <375175.c2609407095@nixpkgs.nixlore.dev>
In-Reply-To: <375175@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#issuecomment-2609407095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get a failure on darwin:
```
 32/724 Test  #31: mullapudi2016_reorder ......................................***Failed  Required regular expression not found. Regex=[Success!
]  2.57 sec
Autoscheduler time (1) is slower than expected:
======================
Manual time: 1.71186ms
Auto time: 37.8206ms
======================
```
