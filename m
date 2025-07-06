From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] update some hashes, and update maintainers list added erkin (me)
Date: Sun, 06 Jul 2025 13:18:04 +0000
Message-ID: <422452.c3041487246@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452#issuecomment-3041487246
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/moderation in light of https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-3013858500.

I agree with the moderation call on that PR and think what happened there was unfortunate, but I also agree with closing this PR. I’m pinging the moderation team not to request any specific action but because it seems clear that we’re going to keep having PRs go this way in future given the new environment we’re in and that they’re likely to get heated like this PR has. I assume the moderation team is already thinking about how to handle these issues, but hopefully an example will be useful food for thought.

My 2¢: I think it would be unfortunate if we end up getting into arguments about scrutinizing people’s em dashes and arguing about whether an LLM was used for contributions. However, I also think that it is inevitable that we are going to start getting many more incorrect PRs. In the past, those were limited by human effort and a reviewer could assume that that if they put effort into them it will reach someone who understands the contribution they submitted and who can learn from the feedback. Now there is no such bottleneck, and the time is more likely to be wasted.

I personally believe that the necessary adjustment will involve it being more acceptable to close incorrect PRs without substantive engagement. In this case, the checkbox for following the contribution guidelines was not ticked, and even after I pointed to the relevant documentation it was not filled out and the contribution still violates our written guidelines. In the past that would likely lead to a reviewer going into more specific detail about the specific guideline being violated.

It is still of course any reviewer’s prerogative to put their time into helping someone else learn about our processes, especially if the contributions in a PR are otherwise valuable, but I think we are going to have to shift norms so that it is acceptable to make the judgement call to close a PR like this with a canned message about contributions needing to meet our guidelines, to avoid a DoS on our already‐insufficient available skilled reviewer time. I believe this PR has already taken up too much reviewer time to be sustainable in the new climate.

However, #415265 shows the potential pitfalls of that approach too. I think that it is important for criteria for such quick closes to be based on the observable quality of the actual changes, and actually enforcing our existing checklists, rather than suspicion of LLM use, but it is inevitable that people are going to incorporate their judgements about a PR’s provenance into such considerations.

It is also inevitable that people making good‐faith contributions with a lot of issues will get a less welcoming response with less reviewer time dedicated to helping them personally. That is unfortunate. Streamlining and improving our contributing documentation and CI further so that more issues can be caught in a self‐service manner will be increasingly important to offset that. (It’ll even help the LLMs…)

@pluiedev While I think this PR was opened in an inappropriate manner, the commits do at least have authorship credit from the original PR. I’m not a fan of @erkingoksuu’s responses but i don’t think your last comment helps to defuse the situation or handle these cases better in future. As committers we should do better even when we consider contributors to be acting inappropriately.

@erkingoksuu Nobody said anything about theft and your repeated accusations towards reviewers frustrated with commit messages and replies that don’t make sense are not cool. I’m assuming good faith that you noticed and fixed these (legitimate) upstream tag rewriting hash issues and Python version build failures, but this PR would have been received much better if you either explained it in your own words (or even didn’t explain it at all) or disclosed that you used an LLM to generate the inaccurate commit message so that people had appropriate context for review.

There are still incorrect and unexplained things about the change here (e.g. `nativeBuildInputs` and `pkgs` as a package argument), and you did not read and address the issues with the commit messages and structure even after I pointed you to the documentation. LLMs or not, please consider that several expert reviewers with limited time to triage thousands of PRs have put time into this PR to point out specific issues with the contribution and procedure here and that you are asking for apologies without having even read the documentation you were pointed to.

Submitting LLM‐generated text or diffs without appropriate disclosure that you do not understand and cannot vouch for the correctness of yourself is harmful to FOSS projects and unkind to their maintainers. We welcome valuable contributions and Nixpkgs has no hard rule against using LLMs to contribute at present, but I strongly encourage you to reconsider your current approach, as the hostile reaction you are getting is a result of behaviour that is – and I don’t use this term lightly – antisocial: there are problems with this PR that require reviewer time to discuss and get resolved, but spending time to explain them has not helped resolve them, and unless we know what parts of the contribution you understand and what issues are a result of LLM output that you cannot explain, reviewing this PR is a time sink.

If a change is submitted by an account belonging to a human with no disclosure about the use of an LLM, then that human has to be accountable for the change and capable of understanding and addressing the feedback given in response.
