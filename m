From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: update to qt6
Date: Wed, 18 Jun 2025 19:47:00 +0000
Message-ID: <399668.r2940476222@nixpkgs.nixlore.dev>
In-Reply-To: <399668@nixpkgs.nixlore.dev>
References: <399668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399668#pullrequestreview-2940476222
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I cannot switch to an earlier phase using the menu on the left, only with the previous/next buttons

This is normal for us.

> The 'overview' page at the end was too big for the size of the window, I had to manually maximize the window to be able to continue

This is, believe it or not, also normal for us :P

![image](https://github.com/user-attachments/assets/c989e07d-b5e0-4cbd-8a4a-bdad2d0f290c)

> The step where I select whether to include LibreOffice, not include LibreOffice or perform a minimal install is in the 'Unfree Software' category, which seems odd.

That screen doesn't exist at all prior to this change. So calamares is doing something weird that we need to account for. This is in fact a showstopper because the buttons in this UI will not do anything, and we lose the ability to allow unfree software.
