From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xkb.extraLayouts does not allow to insert rules
Date: Tue, 19 Dec 2023 08:04:59 +0000
Message-ID: <275351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275351
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
You can add a layout's various parts via xkb.extraLayouts. But for completely custom layouts it will still be impossible to use them (unless activating them directly via xkbcomp or some mechanism like that) because the parts of a layout in xkb are combined and mapped unto physical keyboard definitions by applying the rules found in the xkb/rules directory. And nixOS currently offers no way of inserting rules. 

I know this is a complicated thing to do, so as a workaround it would be nice if the nixOs options would at least allow to override one of the rules files completely...

Btw. let me add that xkb (and every one of its predecessors) is a terrible piece of software, that should just disappear altogether ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275351
