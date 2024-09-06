From: "AlephByte" <AlephByte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Fri, 06 Sep 2024 09:33:37 +0000
Message-ID: <337331.c2333660363@nixpkgs.nixlore.dev>
In-Reply-To: <337331@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#issuecomment-2333660363
X-GitHub-Login: AlephByte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Bug Report: Crash on Info Popup Display in Settings

### Issue Description
The application crashes when certain info popups are displayed, particularly within the Settings tab.

### Steps to Reproduce
1. Navigate to Settings > Cursor Settings > Features
2. Locate "Always keep composer in bound" option
3. Hover over the toggleable button
4. Observe the On/Off text popup
5. Application crashes

### Additional Observations
- Similar crashes occur with almost any popup within the Settings tab
- The issue seems isolated to the "Editor" zone
- No crashes observed when hovering over files in the File Explorer sidebar

### Environment
- Window Manager: Hyprland

If needed I can provide more info about my system.
