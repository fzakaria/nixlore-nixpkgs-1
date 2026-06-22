From: "daviaaze" <daviaaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] softplan-websigner: init at 2.12.1
Date: Mon, 22 Jun 2026 21:03:33 +0000
Message-ID: <411972.c4773048096@nixpkgs.nixlore.dev>
In-Reply-To: <411972@nixpkgs.nixlore.dev>
References: <411972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411972#issuecomment-4773048096
X-GitHub-Login: daviaaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## PR Updated

I've cleaned up the PR based on the feedback from @TheRobot2105 and @qweered:

### Changes made:
1. **Rebased into 2 clean commits** as requested:
   - `maintainers: add daviaaze` — maintainer entry only
   - `softplan-websigner: init at 2.12.1` — package only

2. **Updated the hash** — the upstream binary was updated since the original PR, so the SRI hash has changed from `sha256-Xaj9NvE3H1K7rr7edfreGSjwnP8t1gW42lZjxtpQU3k=` to `sha256-BPpB6WLZHk1zN/RwdHlDe/Zg8ZBX+sY4KftGeE7ggok=`

3. **Applied review suggestions**:
   - Uses `hash` (not `sha256`) in `fetchurl` ✅
   - Uses `lib.licenses.unfree` style in `meta` (not `with lib;`) ✅
   - Fixed double space in `meta =` assignment ✅

4. **Version verified**: 2.12.1 is confirmed to be the latest available version from upstream.

Let me know if anything else needs adjustment!
