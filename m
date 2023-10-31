From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: offer clearer guidelines about blocker vs. non-blocker issues
Date: Tue, 31 Oct 2023 21:27:52 +0000
Message-ID: <264651.rc1378182551@nixpkgs.nixlore.dev>
In-Reply-To: <264651.patch.038313080b66@nixpkgs.nixlore.dev>
References: <264651@nixpkgs.nixlore.dev> <264651.patch.038313080b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264651#discussion_r1378182551
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -316,6 +316,12 @@ When reviewing a pull request, please always be nice and polite. Controversial c
>  
>  GitHub provides reactions as a simple and quick way to provide feedback to pull requests or any comments. The thumb-down reaction should be used with care and if possible accompanied with some explanation so the submitter has directions to improve their contribution.
>  
> +When doing a review, consider focusing on the changes proposed, if you find out about anything that could be improved but is not part of the proposed changes, consider tracking it as an issue, **offer** the original contributor to do a follow-up pull request or do it in that pull request, but remember that you should ideally not make this a blocker or give the impression to the contributor this would be a blocker for this merge. If the follow-up change is structural for the contribution, make your point clear about why you feel it is important to do it before the proposed changes.
> +
> +Also, consider giving to the contributor a clear representation of what you consider to be blocker and not to help them prioritize their efforts towards a potential merge.

```suggestion
Also, consider giving the contributor a clear representation of what you consider to be blockers to help them prioritize their efforts towards a potential merge.
```
