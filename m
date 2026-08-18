From: "c3r5b8" <c3r5b8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 18 Aug 2026 11:37:54 +0000
Message-ID: <363068.c5327606114@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5327606114
X-GitHub-Login: c3r5b8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes

Breeze Light
```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
100.00    0.000644           3       168        72 statx
------ ----------- ----------- --------- --------- ----------------
100.00    0.000644           3       168        72 total
```

Breeze
```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
100.00    0.898788           2    319686    319639 statx
------ ----------- ----------- --------- --------- ----------------
100.00    0.898788           2    319686    319639 total
```
