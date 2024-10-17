From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscod{e,ium}: add url handler startupWMClass
Date: Thu, 17 Oct 2024 20:18:39 +0000
Message-ID: <347688.c2420476609@nixpkgs.nixlore.dev>
In-Reply-To: <347688@nixpkgs.nixlore.dev>
References: <347688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347688#issuecomment-2420476609
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever My suspicions have been confirmed: vscode sets another wmclass for the url handler, meaning this is indeed a upstream issue beyond the desktop items

![grafik](https://github.com/user-attachments/assets/53bf0137-194f-4119-aafb-1685e9707492)

(Note that these were both opened with the regular desktop file)

---

Edit: This got fixed very recently and should hit v1.95 (https://github.com/microsoft/vscode/pull/231472 / https://github.com/microsoft/vscode/issues/154693)
