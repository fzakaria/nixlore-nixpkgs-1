From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-backup-go: init at 1.6.0; git-backup: remove
Date: Thu, 18 Jul 2024 09:10:36 +0000
Message-ID: <327646.c2236013885@nixpkgs.nixlore.dev>
In-Reply-To: <327646@nixpkgs.nixlore.dev>
References: <327646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327646#issuecomment-2236013885
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cafkafk sorry, dropped your package, forgot to tell you 😓

ty for ping now ig :s

---

Maybe `git-backup-go` should just be called `git-backup` long term, I don't think there are a lot of people who actually used the old git-backup, think it was something marsam just packaged for himself. We'd still need to somehow indicate to users that breaking change when updating thou, doing it silently would probably be very rude. 

idk if worth the headache thou?
