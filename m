From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_krita_5.2.3_=E2=86=92_5.2.6?=
Date: Wed, 02 Oct 2024 10:25:56 +0000
Message-ID: <345760.c2388306812@nixpkgs.nixlore.dev>
In-Reply-To: <345760@nixpkgs.nixlore.dev>
References: <345760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345760#issuecomment-2388306812
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc the other maintainer @nek0 

I tried simply updating the version and removing the outdated patch file we have, but I hit a lot of error message like this
```
/build/krita-5.2.6/build/plugins/extensions/pykrita/sip/_tmp/krita/sipkritapart0.cpp: In member function 'virtual bool sipManagedColor::event(QEvent*)':
/build/krita-5.2.6/build/plugins/extensions/pykrita/sip/_tmp/krita/sipkritapart0.cpp:4373:28: error: too few arguments to function
 4373 |     sipMeth = sipIsPyMethod(&sipGILState, &sipPyMethods[0], SIP_NULLPTR, sipName_event);
```

I won't have time/equipment to look into this in the next 1-2 weeks, can someone else take a look?
