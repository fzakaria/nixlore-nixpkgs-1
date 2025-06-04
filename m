From: "z3k0sec" <z3k0sec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: burpsuite-pro: UI Glitch in Burp Suite Pro 2025.4.4 on NixOS - Unreadable Request Text Until Hover or Select
Date: Wed, 04 Jun 2025 11:45:29 +0000
Message-ID: <413767.c2939719892@nixpkgs.nixlore.dev>
In-Reply-To: <413767@nixpkgs.nixlore.dev>
References: <413767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413767#issuecomment-2939719892
X-GitHub-Login: z3k0sec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick follow-up.

I tested the issue under Wayland using Sway, and Burp Suite does not render the UI at all. The window opens, but no elements are visible, and mouse hover doesn't reveal any text or buttons.

Also confirmed that the issue affects both the Community and Pro editions of Burp Suite. 

Additionally, I tested with several OpenJDK versions available on NixOS, including OpenJDK 17 and 21. The issue persists across all of them.

Let me know if you'd like any specific logs or environment details.
