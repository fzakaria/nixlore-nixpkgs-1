From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Mon, 17 Mar 2025 15:20:38 +0000
Message-ID: <390695.c2729929477@nixpkgs.nixlore.dev>
In-Reply-To: <390695@nixpkgs.nixlore.dev>
References: <390695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390695#issuecomment-2729929477
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2025-03-17T14:59:10.2276753Z Current runner version: '2.322.0'
2025-03-17T14:59:10.2303437Z ##[group]Operating System
2025-03-17T14:59:10.2304247Z Ubuntu
2025-03-17T14:59:10.2304840Z 24.04.2
2025-03-17T14:59:10.2305371Z LTS
2025-03-17T14:59:10.2305808Z ##[endgroup]
2025-03-17T14:59:10.2306376Z ##[group]Runner Image
2025-03-17T14:59:10.2306989Z Image: ubuntu-24.04
2025-03-17T14:59:10.2307534Z Version: 20250309.1.0
2025-03-17T14:59:10.2308636Z Included Software: https://github.com/actions/runner-images/blob/ubuntu24/20250309.1/images/ubuntu/Ubuntu2404-Readme.md
2025-03-17T14:59:10.2310005Z Image Release: https://github.com/actions/runner-images/releases/tag/ubuntu24%2F20250309.1
2025-03-17T14:59:10.2311129Z ##[endgroup]
2025-03-17T14:59:10.2311775Z ##[group]Runner Image Provisioner
2025-03-17T14:59:10.2312397Z 2.0.422.1
2025-03-17T14:59:10.2312887Z ##[endgroup]
2025-03-17T14:59:10.2313867Z ##[group]GITHUB_TOKEN Permissions
2025-03-17T14:59:10.2315654Z Metadata: read
2025-03-17T14:59:10.2316320Z ##[endgroup]
2025-03-17T14:59:10.2318550Z Secret source: Actions
2025-03-17T14:59:10.2319483Z Prepare workflow directory
2025-03-17T14:59:10.2716406Z Prepare all required actions
2025-03-17T14:59:10.2752891Z Getting action download info
2025-03-17T14:59:10.5051885Z Download action repository 'actions/download-artifact@fa0a91b85d4f404e444e00e005971372dc801d16' (SHA:fa0a91b85d4f404e444e00e005971372dc801d16)
2025-03-17T14:59:10.8336842Z Download action repository 'actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683' (SHA:11bd71901bbe5b1630ceea73d27597364c9af683)
2025-03-17T14:59:10.8714423Z Download action repository 'cachix/install-nix-action@02a151ada4993995686f9ed4f1be7cfbb229e56f' (SHA:02a151ada4993995686f9ed4f1be7cfbb229e56f)
2025-03-17T14:59:11.0190432Z Download action repository 'actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1' (SHA:4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1)
2025-03-17T14:59:11.1471482Z Download action repository 'actions/download-artifact@v4' (SHA:cc203385981b70ca67e1cc392babf9cc229d5806)
2025-03-17T14:59:11.5502093Z Complete job name: Process
2025-03-17T14:59:11.6469745Z ##[group]Run actions/download-artifact@fa0a91b85d4f404e444e00e005971372dc801d16
2025-03-17T14:59:11.6472413Z with:
2025-03-17T14:59:11.6473224Z   pattern: intermediate-*
2025-03-17T14:59:11.6474140Z   path: intermediate
2025-03-17T14:59:11.6475008Z   merge-multiple: false
2025-03-17T14:59:11.6475892Z   repository: NixOS/nixpkgs
2025-03-17T14:59:11.6476810Z   run-id: 13902550599
2025-03-17T14:59:11.6477912Z ##[endgroup]
2025-03-17T14:59:12.0371289Z Found 5 artifact(s)
2025-03-17T14:59:12.0373499Z Filtering artifacts by pattern 'intermediate-*'
2025-03-17T14:59:12.0392169Z Preparing to download the following artifacts:
2025-03-17T14:59:12.0393760Z - intermediate-x86_64-linux (ID: 2765436313, Size: 3552801)
2025-03-17T14:59:12.0395296Z - intermediate-aarch64-linux (ID: 2765433401, Size: 3448976)
2025-03-17T14:59:12.0396858Z - intermediate-x86_64-darwin (ID: 2765432326, Size: 2806773)
2025-03-17T14:59:12.0398418Z - intermediate-aarch64-darwin (ID: 2765432304, Size: 2799806)
2025-03-17T14:59:12.1129780Z Redirecting to blob download url: https://productionresultssa12.blob.core.windows.net/actions-results/8bf888f9-12c9-478b-a349-49f940ca21b2/workflow-job-run-0091bfe7-f8de-5023-2597-9015ae6dffd8/artifacts/f07ada275bbb6d3c87623b85d656a29c80e00d98c80d0949a98604c7ede7b51a.zip
2025-03-17T14:59:12.1136402Z Starting download of artifact to: /home/runner/work/nixpkgs/nixpkgs/intermediate/intermediate-x86_64-linux
2025-03-17T14:59:12.1294439Z Redirecting to blob download url: https://productionresultssa12.blob.core.windows.net/actions-results/8bf888f9-12c9-478b-a349-49f940ca21b2/workflow-job-run-48be8862-bb75-5c05-8df1-29863bc07771/artifacts/00117e6220a1b900a10c9f762b8725a09eee5e1e1e90edcc14c7c1bb741bbc9e.zip
2025-03-17T14:59:12.1302553Z Starting download of artifact to: /home/runner/work/nixpkgs/nixpkgs/intermediate/intermediate-aarch64-darwin
2025-03-17T14:59:12.1325956Z Redirecting to blob download url: https://productionresultssa12.blob.core.windows.net/actions-results/8bf888f9-12c9-478b-a349-49f940ca21b2/workflow-job-run-43dc0583-057a-5167-6e37-3beacd5c3014/artifacts/bac032d872157b26042cc0c76fbe4f7a307ee7f09f5af74f5f17245f99c52a09.zip
2025-03-17T14:59:12.1331893Z Starting download of artifact to: /home/runner/work/nixpkgs/nixpkgs/intermediate/intermediate-x86_64-darwin
2025-03-17T14:59:12.1423204Z Redirecting to blob download url: https://productionresultssa12.blob.core.windows.net/actions-results/8bf888f9-12c9-478b-a349-49f940ca21b2/workflow-job-run-0acc4399-257e-5035-e620-42f128edb0a0/artifacts/84f16a2d7cc869eb5c3c90e06b8738ee62e8be8f65c078ba89e417acf08358ac.zip
2025-03-17T14:59:12.1430778Z Starting download of artifact to: /home/runner/work/nixpkgs/nixpkgs/intermediate/intermediate-aarch64-linux
2025-03-17T14:59:12.2036137Z (node:1772) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
2025-03-17T14:59:12.2040114Z (Use `node --trace-deprecation ...` to show where the warning was created)
2025-03-17T14:59:12.4367996Z Artifact download completed successfully.
2025-03-17T14:59:12.4403167Z Artifact download completed successfully.
2025-03-17T14:59:12.4662863Z Artifact download completed successfully.
2025-03-17T14:59:12.4698751Z Artifact download completed successfully.
2025-03-17T14:59:12.4700645Z Total of 4 artifact(s) downloaded
2025-03-17T14:59:12.4707520Z Download artifact has finished successfully
2025-03-17T14:59:12.5010595Z ##[group]Run actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683
2025-03-17T14:59:12.5012037Z with:
2025-03-17T14:59:12.5012831Z   ref: 222efba059e3f53ca0f4d8e6d03259940d4d6017
2025-03-17T14:59:12.5013866Z   fetch-depth: 2
2025-03-17T14:59:12.5014625Z   path: nixpkgs
2025-03-17T14:59:12.5015391Z   repository: NixOS/nixpkgs
2025-03-17T14:59:12.5016470Z   token: ***
2025-03-17T14:59:12.5017200Z   ssh-strict: true
2025-03-17T14:59:12.5017958Z   ssh-user: git
2025-03-17T14:59:12.5018743Z   persist-credentials: true
2025-03-17T14:59:12.5019633Z   clean: true
2025-03-17T14:59:12.5020419Z   sparse-checkout-cone-mode: true
2025-03-17T14:59:12.5021466Z   fetch-tags: false
2025-03-17T14:59:12.5022245Z   show-progress: true
2025-03-17T14:59:12.5023030Z   lfs: false
2025-03-17T14:59:12.5023748Z   submodules: false
2025-03-17T14:59:12.5024536Z   set-safe-directory: true
2025-03-17T14:59:12.5025371Z ##[endgroup]
2025-03-17T14:59:12.6030689Z Syncing repository: NixOS/nixpkgs
2025-03-17T14:59:12.6033505Z ##[group]Getting Git version info
2025-03-17T14:59:12.6034806Z Working directory is '/home/runner/work/nixpkgs/nixpkgs/nixpkgs'
2025-03-17T14:59:12.6036657Z [command]/usr/bin/git version
2025-03-17T14:59:12.6085118Z git version 2.48.1
2025-03-17T14:59:12.6111106Z ##[endgroup]
2025-03-17T14:59:12.6124522Z Temporarily overriding HOME='/home/runner/work/_temp/d14c768c-9ae1-435e-afb2-d4c0004889d6' before making global git config changes
2025-03-17T14:59:12.6127112Z Adding repository directory to the temporary git global config as a safe directory
2025-03-17T14:59:12.6129712Z [command]/usr/bin/git config --global --add safe.directory /home/runner/work/nixpkgs/nixpkgs/nixpkgs
2025-03-17T14:59:12.6163188Z ##[group]Initializing the repository
2025-03-17T14:59:12.6167843Z [command]/usr/bin/git init /home/runner/work/nixpkgs/nixpkgs/nixpkgs
2025-03-17T14:59:12.6229248Z hint: Using 'master' as the name for the initial branch. This default branch name
2025-03-17T14:59:12.6231720Z hint: is subject to change. To configure the initial branch name to use in all
2025-03-17T14:59:12.6233736Z hint: of your new repositories, which will suppress this warning, call:
2025-03-17T14:59:12.6235730Z hint:
2025-03-17T14:59:12.6236754Z hint: 	git config --global init.defaultBranch <name>
2025-03-17T14:59:12.6237998Z hint:
2025-03-17T14:59:12.6239229Z hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
2025-03-17T14:59:12.6241864Z hint: 'development'. The just-created branch can be renamed via this command:
2025-03-17T14:59:12.6243218Z hint:
2025-03-17T14:59:12.6244469Z hint: 	git branch -m <name>
2025-03-17T14:59:12.6246245Z Initialized empty Git repository in /home/runner/work/nixpkgs/nixpkgs/nixpkgs/.git/
2025-03-17T14:59:12.6249172Z [command]/usr/bin/git remote add origin https://github.com/NixOS/nixpkgs
2025-03-17T14:59:12.6280741Z ##[endgroup]
2025-03-17T14:59:12.6282264Z ##[group]Disabling automatic garbage collection
2025-03-17T14:59:12.6285137Z [command]/usr/bin/git config --local gc.auto 0
2025-03-17T14:59:12.6315729Z ##[endgroup]
2025-03-17T14:59:12.6317964Z ##[group]Setting up auth
2025-03-17T14:59:12.6322898Z [command]/usr/bin/git config --local --name-only --get-regexp core\.sshCommand
2025-03-17T14:59:12.6354972Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'core\.sshCommand' && git config --local --unset-all 'core.sshCommand' || :"
2025-03-17T14:59:12.6631376Z [command]/usr/bin/git config --local --name-only --get-regexp http\.https\:\/\/github\.com\/\.extraheader
2025-03-17T14:59:12.6663862Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'http\.https\:\/\/github\.com\/\.extraheader' && git config --local --unset-all 'http.https://github.com/.extraheader' || :"
2025-03-17T14:59:12.6891983Z [command]/usr/bin/git config --local http.https://github.com/.extraheader AUTHORIZATION: basic ***
2025-03-17T14:59:12.6929367Z ##[endgroup]
2025-03-17T14:59:12.6932282Z ##[group]Fetching the repository
2025-03-17T14:59:12.6940624Z [command]/usr/bin/git -c protocol.version=2 fetch --no-tags --prune --no-recurse-submodules --depth=2 origin 222efba059e3f53ca0f4d8e6d03259940d4d6017
2025-03-17T14:59:25.8182990Z From https://github.com/NixOS/nixpkgs
2025-03-17T14:59:25.8184265Z  * branch                222efba059e3f53ca0f4d8e6d03259940d4d6017 -> FETCH_HEAD
2025-03-17T14:59:25.8212821Z ##[endgroup]
2025-03-17T14:59:25.8213408Z ##[group]Determining the checkout info
2025-03-17T14:59:25.8214765Z ##[endgroup]
2025-03-17T14:59:25.8220543Z [command]/usr/bin/git sparse-checkout disable
2025-03-17T14:59:25.8259613Z [command]/usr/bin/git config --local --unset-all extensions.worktreeConfig
2025-03-17T14:59:25.8286273Z ##[group]Checking out the ref
2025-03-17T14:59:25.8290133Z [command]/usr/bin/git checkout --progress --force 222efba059e3f53ca0f4d8e6d03259940d4d6017
2025-03-17T14:59:26.8999069Z Updating files:  32% (15400/46811)
2025-03-17T14:59:26.9336521Z Updating files:  33% (15448/46811)
2025-03-17T14:59:26.9666932Z Updating files:  34% (15916/46811)
2025-03-17T14:59:26.9997215Z Updating files:  35% (16384/46811)
2025-03-17T14:59:27.0340062Z Updating files:  36% (16852/46811)
2025-03-17T14:59:27.1029297Z Updating files:  37% (17321/46811)
2025-03-17T14:59:27.1344800Z Updating files:  38% (17789/46811)
2025-03-17T14:59:27.1675632Z Updating files:  39% (18257/46811)
2025-03-17T14:59:27.2003357Z Updating files:  40% (18725/46811)
2025-03-17T14:59:27.2348294Z Updating files:  41% (19193/46811)
2025-03-17T14:59:27.2665358Z Updating files:  42% (19661/46811)
2025-03-17T14:59:27.3009193Z Updating files:  43% (20129/46811)
2025-03-17T14:59:27.3365051Z Updating files:  44% (20597/46811)
2025-03-17T14:59:27.3680311Z Updating files:  45% (21065/46811)
2025-03-17T14:59:27.4407584Z Updating files:  46% (21534/46811)
2025-03-17T14:59:27.4764946Z Updating files:  47% (22002/46811)
2025-03-17T14:59:27.5104785Z Updating files:  48% (22470/46811)
2025-03-17T14:59:27.5462574Z Updating files:  49% (22938/46811)
2025-03-17T14:59:27.5789821Z Updating files:  50% (23406/46811)
2025-03-17T14:59:27.6131178Z Updating files:  51% (23874/46811)
2025-03-17T14:59:27.6482007Z Updating files:  52% (24342/46811)
2025-03-17T14:59:27.6826235Z Updating files:  53% (24810/46811)
2025-03-17T14:59:27.7545348Z Updating files:  54% (25278/46811)
2025-03-17T14:59:27.7859373Z Updating files:  55% (25747/46811)
2025-03-17T14:59:27.8186102Z Updating files:  56% (26215/46811)
2025-03-17T14:59:27.8504511Z Updating files:  57% (26683/46811)
2025-03-17T14:59:27.8837379Z Updating files:  58% (27151/46811)
2025-03-17T14:59:27.8966197Z Updating files:  59% (27619/46811)
2025-03-17T14:59:27.9268769Z Updating files:  59% (27807/46811)
2025-03-17T14:59:27.9551432Z Updating files:  60% (28087/46811)
2025-03-17T14:59:27.9896538Z Updating files:  61% (28555/46811)
2025-03-17T14:59:28.0188061Z Updating files:  62% (29023/46811)
2025-03-17T14:59:28.0808577Z Updating files:  63% (29491/46811)
2025-03-17T14:59:28.1069345Z Updating files:  64% (29960/46811)
2025-03-17T14:59:28.1338309Z Updating files:  65% (30428/46811)
2025-03-17T14:59:28.2035591Z Updating files:  66% (30896/46811)
2025-03-17T14:59:28.2348234Z Updating files:  67% (31364/46811)
2025-03-17T14:59:28.2662588Z Updating files:  68% (31832/46811)
2025-03-17T14:59:28.2984162Z Updating files:  69% (32300/46811)
2025-03-17T14:59:28.3351588Z Updating files:  70% (32768/46811)
2025-03-17T14:59:28.3714672Z Updating files:  71% (33236/46811)
2025-03-17T14:59:28.4084798Z Updating files:  72% (33704/46811)
2025-03-17T14:59:28.4442361Z Updating files:  73% (34173/46811)
2025-03-17T14:59:28.4805251Z Updating files:  74% (34641/46811)
2025-03-17T14:59:28.5489654Z Updating files:  75% (35109/46811)
2025-03-17T14:59:28.5856650Z Updating files:  76% (35577/46811)
2025-03-17T14:59:28.6214556Z Updating files:  77% (36045/46811)
2025-03-17T14:59:28.6575484Z Updating files:  78% (36513/46811)
2025-03-17T14:59:28.6936189Z Updating files:  79% (36981/46811)
2025-03-17T14:59:28.7303605Z Updating files:  80% (37449/46811)
2025-03-17T14:59:28.7674871Z Updating files:  81% (37917/46811)
2025-03-17T14:59:28.8036801Z Updating files:  82% (38386/46811)
2025-03-17T14:59:28.8952133Z Updating files:  83% (38854/46811)
2025-03-17T14:59:28.8966517Z Updating files:  84% (39322/46811)
2025-03-17T14:59:28.9327232Z Updating files:  84% (39339/46811)
2025-03-17T14:59:28.9681507Z Updating files:  85% (39790/46811)
2025-03-17T14:59:29.0035678Z Updating files:  86% (40258/46811)
2025-03-17T14:59:29.0399287Z Updating files:  87% (40726/46811)
2025-03-17T14:59:29.0961635Z Updating files:  88% (41194/46811)
2025-03-17T14:59:29.1259430Z Updating files:  89% (41662/46811)
2025-03-17T14:59:29.1503760Z Updating files:  90% (42130/46811)
2025-03-17T14:59:29.1783500Z Updating files:  91% (42599/46811)
2025-03-17T14:59:29.2081926Z Updating files:  92% (43067/46811)
2025-03-17T14:59:29.2752084Z Updating files:  93% (43535/46811)
2025-03-17T14:59:29.3036297Z Updating files:  94% (44003/46811)
2025-03-17T14:59:29.3328529Z Updating files:  95% (44471/46811)
2025-03-17T14:59:29.3581419Z Updating files:  96% (44939/46811)
2025-03-17T14:59:29.3881633Z Updating files:  97% (45407/46811)
2025-03-17T14:59:29.4178675Z Updating files:  98% (45875/46811)
2025-03-17T14:59:29.4734688Z Updating files:  99% (46343/46811)
2025-03-17T14:59:29.4735478Z Updating files: 100% (46811/46811)
2025-03-17T14:59:29.4735976Z Updating files: 100% (46811/46811), done.
2025-03-17T14:59:29.5628261Z Note: switching to '222efba059e3f53ca0f4d8e6d03259940d4d6017'.
2025-03-17T14:59:29.5629040Z 
2025-03-17T14:59:29.5629390Z You are in 'detached HEAD' state. You can look around, make experimental
2025-03-17T14:59:29.5630144Z changes and commit them, and you can discard any commits you make in this
2025-03-17T14:59:29.5630862Z state without impacting any branches by switching back to a branch.
2025-03-17T14:59:29.5631505Z 
2025-03-17T14:59:29.5631782Z If you want to create a new branch to retain commits you create, you may
2025-03-17T14:59:29.5632444Z do so (now or later) by using -c with the switch command. Example:
2025-03-17T14:59:29.5632845Z 
2025-03-17T14:59:29.5633001Z   git switch -c <new-branch-name>
2025-03-17T14:59:29.5633271Z 
2025-03-17T14:59:29.5633417Z Or undo this operation with:
2025-03-17T14:59:29.5633666Z 
2025-03-17T14:59:29.5633790Z   git switch -
2025-03-17T14:59:29.5633971Z 
2025-03-17T14:59:29.5634293Z Turn off this advice by setting config variable advice.detachedHead to false
2025-03-17T14:59:29.5634755Z 
2025-03-17T14:59:29.5635307Z HEAD is now at 222efba05 Merge 9397b86bb32c19eccf8c77a7b61bb978d193d006 into bf2052cbf49a963cc0a2372a723bea167deebe05
2025-03-17T14:59:29.5678091Z ##[endgroup]
2025-03-17T14:59:29.5723866Z [command]/usr/bin/git log -1 --format=%H
2025-03-17T14:59:29.5747572Z 222efba059e3f53ca0f4d8e6d03259940d4d6017
2025-03-17T14:59:29.5895656Z ##[group]Run cachix/install-nix-action@02a151ada4993995686f9ed4f1be7cfbb229e56f
2025-03-17T14:59:29.5896064Z with:
2025-03-17T14:59:29.5896265Z   extra_nix_config: sandbox = true
2025-03-17T14:59:29.5896514Z   enable_kvm: true
2025-03-17T14:59:29.5896721Z ##[endgroup]
2025-03-17T14:59:29.5983789Z ##[group]Run ${GITHUB_ACTION_PATH}/install-nix.sh
2025-03-17T14:59:29.5984186Z [36;1m${GITHUB_ACTION_PATH}/install-nix.sh[0m
2025-03-17T14:59:29.6035226Z shell: /usr/bin/bash --noprofile --norc -e -o pipefail {0}
2025-03-17T14:59:29.6035575Z env:
2025-03-17T14:59:29.6035780Z   INPUT_EXTRA_NIX_CONFIG: sandbox = true
2025-03-17T14:59:29.6036050Z   INPUT_GITHUB_ACCESS_TOKEN: 
2025-03-17T14:59:29.6036283Z   INPUT_INSTALL_OPTIONS: 
2025-03-17T14:59:29.6036489Z   INPUT_INSTALL_URL: 
2025-03-17T14:59:29.6036704Z   INPUT_NIX_PATH: 
2025-03-17T14:59:29.6036895Z   INPUT_ENABLE_KVM: true
2025-03-17T14:59:29.6037426Z   GITHUB_TOKEN: ***
2025-03-17T14:59:29.6037632Z ##[endgroup]
2025-03-17T14:59:29.6149772Z ##[group]Enabling KVM support
2025-03-17T14:59:29.6216582Z KERNEL=="kvm", GROUP="kvm", MODE="0666", OPTIONS+="static_node=kvm"
2025-03-17T14:59:29.6518587Z Enabled KVM
2025-03-17T14:59:29.6519421Z ##[endgroup]
2025-03-17T14:59:29.6519873Z ##[group]Installing Nix
2025-03-17T14:59:29.6802578Z installer options: --no-channel-add --darwin-use-unencrypted-nix-store-volume --nix-extra-conf-file /tmp/tmp.JgNHoD7REZ/nix.conf --daemon --daemon-user-count 8
2025-03-17T14:59:29.6997641Z * Host releases.nixos.org:443 was resolved.
2025-03-17T14:59:29.7003081Z * IPv6: 2a04:4e42:b::729
2025-03-17T14:59:29.7003412Z * IPv4: 151.101.46.217
2025-03-17T14:59:29.7003715Z *   Trying 151.101.46.217:443...
2025-03-17T14:59:29.7102256Z * Connected to releases.nixos.org (151.101.46.217) port 443
2025-03-17T14:59:29.7116280Z * ALPN: curl offers h2,http/1.1
2025-03-17T14:59:29.7118140Z } [5 bytes data]
2025-03-17T14:59:29.7118619Z * TLSv1.3 (OUT), TLS handshake, Client hello (1):
2025-03-17T14:59:29.7119149Z } [512 bytes data]
2025-03-17T14:59:29.7327700Z *  CAfile: /etc/ssl/certs/ca-certificates.crt
2025-03-17T14:59:29.7328230Z *  CApath: /etc/ssl/certs
2025-03-17T14:59:29.7358756Z { [5 bytes data]
2025-03-17T14:59:29.7359181Z * TLSv1.3 (IN), TLS handshake, Server hello (2):
2025-03-17T14:59:29.7359659Z { [104 bytes data]
2025-03-17T14:59:29.7360026Z * TLSv1.2 (IN), TLS handshake, Certificate (11):
2025-03-17T14:59:29.7360305Z { [2827 bytes data]
2025-03-17T14:59:29.7360576Z * TLSv1.2 (IN), TLS handshake, Server key exchange (12):
2025-03-17T14:59:29.7360866Z { [300 bytes data]
2025-03-17T14:59:29.7361281Z * TLSv1.2 (IN), TLS handshake, Server finished (14):
2025-03-17T14:59:29.7361570Z { [4 bytes data]
2025-03-17T14:59:29.7361839Z * TLSv1.2 (OUT), TLS handshake, Client key exchange (16):
2025-03-17T14:59:29.7362129Z } [37 bytes data]
2025-03-17T14:59:29.7362411Z * TLSv1.2 (OUT), TLS change cipher, Change cipher spec (1):
2025-03-17T14:59:29.7362702Z } [1 bytes data]
2025-03-17T14:59:29.7362924Z * TLSv1.2 (OUT), TLS handshake, Finished (20):
2025-03-17T14:59:29.7363187Z } [16 bytes data]
2025-03-17T14:59:29.7447172Z * TLSv1.2 (IN), TLS handshake, Finished (20):
2025-03-17T14:59:29.7447779Z { [16 bytes data]
2025-03-17T14:59:29.7448602Z * SSL connection using TLSv1.2 / ECDHE-RSA-CHACHA20-POLY1305 / X25519 / RSASSA-PSS
2025-03-17T14:59:29.7449511Z * ALPN: server accepted h2
2025-03-17T14:59:29.7450013Z * Server certificate:
2025-03-17T14:59:29.7450301Z *  subject: CN=releases.nixos.org
2025-03-17T14:59:29.7450616Z *  start date: Oct 11 20:56:16 2024 GMT
2025-03-17T14:59:29.7451173Z *  expire date: Nov 12 20:56:15 2025 GMT
2025-03-17T14:59:29.7451675Z *  subjectAltName: host "releases.nixos.org" matched cert's "releases.nixos.org"
2025-03-17T14:59:29.7452305Z *  issuer: C=BE; O=GlobalSign nv-sa; CN=GlobalSign Atlas R3 DV TLS CA 2024 Q4
2025-03-17T14:59:29.7452997Z *  SSL certificate verify ok.
2025-03-17T14:59:29.7453444Z *   Certificate level 0: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
2025-03-17T14:59:29.7454306Z *   Certificate level 1: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
2025-03-17T14:59:29.7454968Z *   Certificate level 2: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
2025-03-17T14:59:29.7455433Z } [5 bytes data]
2025-03-17T14:59:29.7455629Z * using HTTP/2
2025-03-17T14:59:29.7455982Z * [HTTP/2] [1] OPENED stream for https://releases.nixos.org/nix/nix-2.26.3/install
2025-03-17T14:59:29.7456385Z * [HTTP/2] [1] [:method: GET]
2025-03-17T14:59:29.7456628Z * [HTTP/2] [1] [:scheme: https]
2025-03-17T14:59:29.7456897Z * [HTTP/2] [1] [:authority: releases.nixos.org]
2025-03-17T14:59:29.7457202Z * [HTTP/2] [1] [:path: /nix/nix-2.26.3/install]
2025-03-17T14:59:29.7457485Z * [HTTP/2] [1] [user-agent: curl/8.5.0]
2025-03-17T14:59:29.7457754Z * [HTTP/2] [1] [accept: */*]
2025-03-17T14:59:29.7457978Z } [5 bytes data]
2025-03-17T14:59:29.7458183Z > GET /nix/nix-2.26.3/install HTTP/2
2025-03-17T14:59:29.7458443Z > Host: releases.nixos.org
2025-03-17T14:59:29.7458676Z > User-Agent: curl/8.5.0
2025-03-17T14:59:29.7458890Z > Accept: */*
2025-03-17T14:59:29.7459077Z > 
2025-03-17T14:59:29.7551475Z { [5 bytes data]
2025-03-17T14:59:29.7556215Z < HTTP/2 200 
2025-03-17T14:59:29.7556708Z < last-modified: Wed, 05 Mar 2025 18:21:15 GMT
2025-03-17T14:59:29.7557356Z < etag: "c6753896884bce9b95ec3ca7be157ef6"
2025-03-17T14:59:29.7557985Z < x-amz-server-side-encryption: AES256
2025-03-17T14:59:29.7558582Z < content-type: text/plain
2025-03-17T14:59:29.7559043Z < server: AmazonS3
2025-03-17T14:59:29.7559443Z < via: 1.1 varnish, 1.1 varnish
2025-03-17T14:59:29.7559931Z < access-control-allow-origin: *
2025-03-17T14:59:29.7560417Z < accept-ranges: bytes
2025-03-17T14:59:29.7560845Z < date: Mon, 17 Mar 2025 14:59:29 GMT
2025-03-17T14:59:29.7561563Z < age: 72421
2025-03-17T14:59:29.7562096Z < x-served-by: cache-dub4357-DUB, cache-nyc-kteb1890048-NYC
2025-03-17T14:59:29.7562721Z < x-cache: HIT, HIT
2025-03-17T14:59:29.7563081Z < x-cache-hits: 9, 3
2025-03-17T14:59:29.7563467Z < content-length: 4267
2025-03-17T14:59:29.7563825Z < 
2025-03-17T14:59:29.7564113Z { [5 bytes data]
2025-03-17T14:59:29.7564559Z * Connection #0 to host releases.nixos.org left intact
2025-03-17T14:59:29.7633228Z downloading Nix 2.26.3 binary tarball for x86_64-linux from 'https://releases.nixos.org/nix/nix-2.26.3/nix-2.26.3-x86_64-linux.tar.xz' to '/tmp/nix-binary-tarball-unpack.pgRPt9GTQP'...
2025-03-17T14:59:29.7681702Z   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
2025-03-17T14:59:29.7682657Z                                  Dload  Upload   Total   Spent    Left  Speed
2025-03-17T14:59:29.7683017Z 
2025-03-17T14:59:30.0184901Z   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
2025-03-17T14:59:30.0187098Z 100 22.6M  100 22.6M    0     0  90.5M      0 --:--:-- --:--:-- --:--:-- 90.6M
2025-03-17T14:59:31.5886312Z Note: a multi-user installation is possible. See https://nixos.org/manual/nix/stable/installation/installing-binary.html#multi-user-installation
2025-03-17T14:59:31.5896588Z Warning: the flag --darwin-use-unencrypted-nix-store-volume
2025-03-17T14:59:31.5897299Z          is no longer needed and will be removed in the future.
2025-03-17T14:59:31.5897689Z 
2025-03-17T14:59:31.5907739Z [1;31mSwitching to the Multi-user Installer[0m
2025-03-17T14:59:31.6008068Z [32mWelcome to the Multi-User Nix Installation
2025-03-17T14:59:31.6018265Z [0m
2025-03-17T14:59:31.6018792Z This installation tool will set up your computer with the Nix package
2025-03-17T14:59:31.6019322Z manager. This will happen in a few stages:
2025-03-17T14:59:31.6019655Z 
2025-03-17T14:59:31.6019963Z 1. Make sure your computer doesn't already have Nix. If it does, I
2025-03-17T14:59:31.6020739Z    will show you instructions on how to clean up your old install.
2025-03-17T14:59:31.6021679Z 
2025-03-17T14:59:31.6021967Z 2. Show you what I am going to install and where. Then I will ask
2025-03-17T14:59:31.6022562Z    if you are ready to continue.
2025-03-17T14:59:31.6023077Z 
2025-03-17T14:59:31.6023641Z 3. Create the system users [34m(uids [30001..30008])[0m and groups [34m(gid 30000)[0m
2025-03-17T14:59:31.6024433Z    that the Nix daemon uses to run builds. To create system users
2025-03-17T14:59:31.6025161Z    in a different range, exit and run this tool again with
2025-03-17T14:59:31.6025737Z    NIX_FIRST_BUILD_UID set.
2025-03-17T14:59:31.6026029Z 
2025-03-17T14:59:31.6026292Z 4. Perform the basic installation of the Nix files daemon.
2025-03-17T14:59:31.6026784Z 
2025-03-17T14:59:31.6027166Z 5. Configure your shell to import special Nix Profile files, so you
2025-03-17T14:59:31.6027865Z    can use Nix.
2025-03-17T14:59:31.6028116Z 
2025-03-17T14:59:31.6028305Z 6. Start the Nix daemon.
2025-03-17T14:59:31.6028599Z 
2025-03-17T14:59:31.6029122Z [32m[4;32mWould you like to see a more detailed list of what I will do?
2025-03-17T14:59:31.6029942Z [0mNo TTY, assuming you would say yes :)
2025-03-17T14:59:31.6031314Z 
2025-03-17T14:59:31.6031577Z I will:
2025-03-17T14:59:31.6031806Z 
2025-03-17T14:59:31.6032105Z  - make sure your computer doesn't already have Nix files
2025-03-17T14:59:31.6032869Z    (if it does, I will tell you how to clean them up.)
2025-03-17T14:59:31.6033695Z  - create local users (see the list above for the users I'll make)
2025-03-17T14:59:31.6034425Z  - create a local group (nixbld)
2025-03-17T14:59:31.6034779Z  - install Nix in /nix
2025-03-17T14:59:31.6035059Z  - create a configuration file in /etc/nix
2025-03-17T14:59:31.6035492Z  - set up the "default profile" by creating some Nix-related files in
2025-03-17T14:59:31.6035885Z    /root
2025-03-17T14:59:31.6047779Z  - back up /etc/bash.bashrc to /etc/bash.bashrc.backup-before-nix
2025-03-17T14:59:31.6048577Z  - update /etc/bash.bashrc to include some Nix configuration
2025-03-17T14:59:31.6059764Z  - load and start a service (at /etc/systemd/system/nix-daemon.service
2025-03-17T14:59:31.6060503Z    and /etc/systemd/system/nix-daemon.socket) for nix-daemon
2025-03-17T14:59:31.6060784Z 
2025-03-17T14:59:31.6061975Z [32m[4;32mReady to continue?
2025-03-17T14:59:31.6062492Z [0mNo TTY, assuming you would say yes :)
2025-03-17T14:59:31.6085609Z 
2025-03-17T14:59:31.6086213Z [34m---- let's talk about sudo -----------------------------------------------------
2025-03-17T14:59:31.6096313Z [0mThis script is going to call sudo a lot. Normally, it would show you
2025-03-17T14:59:31.6096909Z exactly what commands it is running and why. However, the script is
2025-03-17T14:59:31.6097269Z run in a headless fashion, like this:
2025-03-17T14:59:31.6097455Z 
2025-03-17T14:59:31.6097591Z   $ curl -L https://nixos.org/nix/install | sh
2025-03-17T14:59:31.6097824Z 
2025-03-17T14:59:31.6098093Z or maybe in a CI pipeline. Because of that, I'm going to skip the
2025-03-17T14:59:31.6098702Z verbose output in the interest of brevity.
2025-03-17T14:59:31.6099073Z 
2025-03-17T14:59:31.6099214Z If you would like to
2025-03-17T14:59:31.6099610Z see the output, try like this:
2025-03-17T14:59:31.6099862Z 
2025-03-17T14:59:31.6100117Z   $ curl -L -o install-nix https://nixos.org/nix/install
2025-03-17T14:59:31.6100628Z   $ sh ./install-nix
2025-03-17T14:59:31.6100827Z 
2025-03-17T14:59:31.6100838Z 
2025-03-17T14:59:31.6101539Z [32m~~> Checking for artifacts of previous installs
2025-03-17T14:59:31.6108538Z [0mBefore I try to install, I'll check for signs Nix already is or has
2025-03-17T14:59:31.6109095Z been installed on this system.
2025-03-17T14:59:31.6141720Z 
2025-03-17T14:59:31.6142353Z [34m---- Nix config report ---------------------------------------------------------
2025-03-17T14:59:31.6143114Z [0m[1m        Temp Dir[0m:	/tmp/tmp.lhaZacsbbs
2025-03-17T14:59:31.6143651Z [1m        Nix Root[0m:	/nix
2025-03-17T14:59:31.6144078Z [1m     Build Users[0m:	8
2025-03-17T14:59:31.6144512Z [1m  Build Group ID[0m:	30000
2025-03-17T14:59:31.6145198Z [1mBuild Group Name[0m:	nixbld
2025-03-17T14:59:31.6145464Z 
2025-03-17T14:59:31.6145632Z [4;34mbuild users:
2025-03-17T14:59:31.6146172Z [0m[1m    Username[0m:	UID
2025-03-17T14:59:31.6254553Z [1m     nixbld1[0m:	30001
2025-03-17T14:59:31.6264811Z [1m     nixbld2[0m:	30002
2025-03-17T14:59:31.6274785Z [1m     nixbld3[0m:	30003
2025-03-17T14:59:31.6284739Z [1m     nixbld4[0m:	30004
2025-03-17T14:59:31.6294722Z [1m     nixbld5[0m:	30005
2025-03-17T14:59:31.6304666Z [1m     nixbld6[0m:	30006
2025-03-17T14:59:31.6314509Z [1m     nixbld7[0m:	30007
2025-03-17T14:59:31.6324407Z [1m     nixbld8[0m:	30008
2025-03-17T14:59:31.6324703Z 
2025-03-17T14:59:31.6324957Z [32m[4;32mReady to continue?
2025-03-17T14:59:31.6325539Z [0mNo TTY, assuming you would say yes :)
2025-03-17T14:59:31.6325934Z 
2025-03-17T14:59:31.6326215Z [32m~~> Setting up the build group nixbld
2025-03-17T14:59:31.7034049Z [0m[1m            Created[0m:	Yes
2025-03-17T14:59:31.7057928Z 
2025-03-17T14:59:31.7058463Z [32m~~> Setting up the build user nixbld1
2025-03-17T14:59:31.7223502Z useradd warning: nixbld1's uid 30001 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.7321618Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.7327302Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.7345249Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.7365548Z [1m              Note[0m:	Nix build user 1
2025-03-17T14:59:31.7383570Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.7445470Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.7463273Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.7473959Z 
2025-03-17T14:59:31.7474279Z [32m~~> Setting up the build user nixbld2
2025-03-17T14:59:31.7613046Z useradd warning: nixbld2's uid 30002 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.7729093Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.7734822Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.7753428Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.7773920Z [1m              Note[0m:	Nix build user 2
2025-03-17T14:59:31.7791877Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.7810726Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.7830214Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.7841210Z 
2025-03-17T14:59:31.7841815Z [32m~~> Setting up the build user nixbld3
2025-03-17T14:59:31.7977340Z useradd warning: nixbld3's uid 30003 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.8068862Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.8074859Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.8097132Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.8118633Z [1m              Note[0m:	Nix build user 3
2025-03-17T14:59:31.8136906Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.8155439Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.8173954Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.8185052Z 
2025-03-17T14:59:31.8185557Z [32m~~> Setting up the build user nixbld4
2025-03-17T14:59:31.8319793Z useradd warning: nixbld4's uid 30004 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.8417451Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.8423010Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.8441381Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.8462243Z [1m              Note[0m:	Nix build user 4
2025-03-17T14:59:31.8480446Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.8499923Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.8518256Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.8529099Z 
2025-03-17T14:59:31.8529422Z [32m~~> Setting up the build user nixbld5
2025-03-17T14:59:31.8664382Z useradd warning: nixbld5's uid 30005 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.8753197Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.8758868Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.8777460Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.8797930Z [1m              Note[0m:	Nix build user 5
2025-03-17T14:59:31.8816224Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.8835264Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.8853321Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.8864670Z 
2025-03-17T14:59:31.8865196Z [32m~~> Setting up the build user nixbld6
2025-03-17T14:59:31.9014113Z useradd warning: nixbld6's uid 30006 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.9110376Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.9116536Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.9134915Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.9156365Z [1m              Note[0m:	Nix build user 6
2025-03-17T14:59:31.9174496Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.9193518Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.9211537Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.9222786Z 
2025-03-17T14:59:31.9223200Z [32m~~> Setting up the build user nixbld7
2025-03-17T14:59:31.9353838Z useradd warning: nixbld7's uid 30007 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.9448333Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.9453769Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.9471937Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.9493044Z [1m              Note[0m:	Nix build user 7
2025-03-17T14:59:31.9510884Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.9531617Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.9550320Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.9561451Z 
2025-03-17T14:59:31.9561998Z [32m~~> Setting up the build user nixbld8
2025-03-17T14:59:31.9691552Z useradd warning: nixbld8's uid 30008 is greater than SYS_UID_MAX 999
2025-03-17T14:59:31.9785174Z [0m[1m           Created[0m:	Yes
2025-03-17T14:59:31.9790532Z [1m            Hidden[0m:	Yes
2025-03-17T14:59:31.9809160Z [1m    Home Directory[0m:	/var/empty
2025-03-17T14:59:31.9830086Z [1m              Note[0m:	Nix build user 8
2025-03-17T14:59:31.9848380Z [1m   Logins Disabled[0m:	Yes
2025-03-17T14:59:31.9867678Z [1m  Member of nixbld[0m:	Yes
2025-03-17T14:59:31.9885593Z [1m    PrimaryGroupID[0m:	30000
2025-03-17T14:59:31.9885951Z 
2025-03-17T14:59:31.9886257Z [32m~~> Setting up the basic directory structure
2025-03-17T14:59:32.0012698Z [0minstall: creating directory '/nix'
2025-03-17T14:59:32.0013466Z install: creating directory '/nix/var'
2025-03-17T14:59:32.0014076Z install: creating directory '/nix/var/log'
2025-03-17T14:59:32.0014526Z install: creating directory '/nix/var/log/nix'
2025-03-17T14:59:32.0014963Z install: creating directory '/nix/var/log/nix/drvs'
2025-03-17T14:59:32.0015462Z install: creating directory '/nix/var/nix'
2025-03-17T14:59:32.0016014Z install: creating directory '/nix/var/nix/db'
2025-03-17T14:59:32.0016558Z install: creating directory '/nix/var/nix/gcroots'
2025-03-17T14:59:32.0016954Z install: creating directory '/nix/var/nix/profiles'
2025-03-17T14:59:32.0017322Z install: creating directory '/nix/var/nix/temproots'
2025-03-17T14:59:32.0017683Z install: creating directory '/nix/var/nix/userpool'
2025-03-17T14:59:32.0018075Z install: creating directory '/nix/var/nix/daemon-socket'
2025-03-17T14:59:32.0018486Z install: creating directory '/nix/var/nix/gcroots/per-user'
2025-03-17T14:59:32.0018936Z install: creating directory '/nix/var/nix/profiles/per-user'
2025-03-17T14:59:32.0093575Z install: creating directory '/nix/store'
2025-03-17T14:59:32.0172356Z install: creating directory '/etc/nix'
2025-03-17T14:59:32.0182281Z 
2025-03-17T14:59:32.0182612Z [32m~~> Installing Nix
2025-03-17T14:59:32.2132059Z [0m      Alright! We have our first nix at /nix/store/x3235311q3n51rppm2y2ycwd7nb3mgpn-nix-2.26.3
2025-03-17T14:59:32.2715764Z       Just finished getting the nix database ready.
2025-03-17T14:59:32.2718301Z 
2025-03-17T14:59:32.2719631Z [32m~~> Setting up shell profiles: /etc/bashrc /etc/profile.d/nix.sh /etc/zshrc /etc/bash.bashrc /etc/zsh/zshrc
2025-03-17T14:59:32.2896521Z [0m
2025-03-17T14:59:32.2896947Z # Nix
2025-03-17T14:59:32.2897517Z if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
2025-03-17T14:59:32.2898450Z   . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
2025-03-17T14:59:32.2899135Z fi
2025-03-17T14:59:32.2899353Z # End Nix
2025-03-17T14:59:32.2899679Z 
2025-03-17T14:59:32.3072413Z 
2025-03-17T14:59:32.3072779Z # Nix
2025-03-17T14:59:32.3073175Z if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
2025-03-17T14:59:32.3073908Z   . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
2025-03-17T14:59:32.3074479Z fi
2025-03-17T14:59:32.3074771Z # End Nix
2025-03-17T14:59:32.3074950Z 
2025-03-17T14:59:32.3243874Z 
2025-03-17T14:59:32.3244041Z # Nix
2025-03-17T14:59:32.3244483Z if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
2025-03-17T14:59:32.3244994Z   . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
2025-03-17T14:59:32.3245545Z fi
2025-03-17T14:59:32.3245838Z # End Nix
2025-03-17T14:59:32.3246014Z 
2025-03-17T14:59:32.3406843Z 
2025-03-17T14:59:32.3407029Z # Nix
2025-03-17T14:59:32.3407464Z if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
2025-03-17T14:59:32.3408117Z   . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
2025-03-17T14:59:32.3408718Z fi
2025-03-17T14:59:32.3409015Z # End Nix
2025-03-17T14:59:32.3409192Z 
2025-03-17T14:59:32.3431824Z 
2025-03-17T14:59:32.3432819Z [32m~~> Setting up shell profiles for Fish with conf.d/nix.fish inside /etc/fish /usr/local/etc/fish /opt/homebrew/etc/fish /opt/local/etc/fish
2025-03-17T14:59:32.3495640Z [0m
2025-03-17T14:59:32.3496198Z [32m~~> Setting up the default profile
2025-03-17T14:59:32.3779807Z installing 'nix-2.26.3'
2025-03-17T14:59:32.3916790Z building '/nix/store/5afca9ydks0pp5szkwwhi7a6m2zmgk9g-user-environment.drv'...
2025-03-17T14:59:32.4321552Z installing 'nss-cacert-3.107'
2025-03-17T14:59:32.4453246Z building '/nix/store/ilxzpc39hcw5jr229rmajjkyz1a0fym1-user-environment.drv'...
2025-03-17T14:59:32.4665414Z [0m
2025-03-17T14:59:32.4665919Z [32m~~> Setting up the nix-daemon systemd service
2025-03-17T14:59:32.5035914Z Created symlink /etc/systemd/system/nix-daemon.service → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.service.
2025-03-17T14:59:32.7656442Z Created symlink /etc/systemd/system/nix-daemon.socket → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.socket.
2025-03-17T14:59:32.7658252Z Created symlink /etc/systemd/system/sockets.target.wants/nix-daemon.socket → /nix/var/nix/profiles/default/lib/systemd/system/nix-daemon.socket.
2025-03-17T14:59:33.3422149Z [0m[32mAlright! We're done!
2025-03-17T14:59:33.3443400Z [0mTry it! Open a new terminal, and type:
2025-03-17T14:59:33.3444881Z 
2025-03-17T14:59:33.3445127Z   $ nix-shell -p nix-info --run "nix-info -m"
2025-03-17T14:59:33.3445482Z 
2025-03-17T14:59:33.3445844Z Thank you for using this installer. If you have any feedback or need
2025-03-17T14:59:33.3446422Z help, don't hesitate:
2025-03-17T14:59:33.3446659Z 
2025-03-17T14:59:33.3446797Z You can open an issue at
2025-03-17T14:59:33.3447460Z https://github.com/NixOS/nix/issues/new?labels=installer&template=installer.md
2025-03-17T14:59:33.3448039Z 
2025-03-17T14:59:33.3448309Z Or get in touch with the community: https://nixos.org/community
2025-03-17T14:59:33.3465263Z 
2025-03-17T14:59:33.3467011Z [34m---- Reminders -----------------------------------------------------------------
2025-03-17T14:59:33.3467680Z [0m[34m[ 1 ][0m
2025-03-17T14:59:33.3468141Z Nix won't work in active shell sessions until you restart them.
2025-03-17T14:59:33.3468559Z 
2025-03-17T14:59:33.4174482Z ##[endgroup]
2025-03-17T14:59:33.4238221Z ##[group]Run nix-build nixpkgs/ci -A eval.combine \
2025-03-17T14:59:33.4238628Z [36;1mnix-build nixpkgs/ci -A eval.combine \[0m
2025-03-17T14:59:33.4238946Z [36;1m  --arg resultsDir ./intermediate \[0m
2025-03-17T14:59:33.4239225Z [36;1m  -o prResult[0m
2025-03-17T14:59:33.4289081Z shell: /usr/bin/bash -e {0}
2025-03-17T14:59:33.4289336Z env:
2025-03-17T14:59:33.4289535Z   TMPDIR: /home/runner/work/_temp
2025-03-17T14:59:33.4289783Z ##[endgroup]
2025-03-17T14:59:33.4617611Z unpacking 'https://github.com/NixOS/nixpkgs/archive/573c650e8a14b2faa0041645ab18aed7e60f0c9a.tar.gz' into the Git cache...
2025-03-17T14:59:57.5582930Z this derivation will be built:
2025-03-17T14:59:57.5584288Z   /nix/store/jly50n99p284l155p4nhdjgh96ahybgf-combined-result.drv
2025-03-17T14:59:57.5585357Z these 37 paths will be fetched (14.23 MiB download, 72.20 MiB unpacked):
2025-03-17T14:59:57.5586179Z   /nix/store/2dc40slfyaxqmap48ji88c6p3mgbl7vn-acl-2.3.2
2025-03-17T14:59:57.5587061Z   /nix/store/4a6p9r823ih59vkhcznjznri9gan9565-attr-2.5.2
2025-03-17T14:59:57.5587659Z   /nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37
2025-03-17T14:59:57.5588271Z   /nix/store/fkrsaskxaa3jlxih84w5c7kward5gdkl-bzip2-1.0.8
2025-03-17T14:59:57.5588985Z   /nix/store/p406mc3r448lfrl0qgqm4cg8qax7jw5v-bzip2-1.0.8-bin
2025-03-17T14:59:57.5589707Z   /nix/store/vz67zaqyfln2jcqwar682kdlrxfx9vq1-coreutils-9.6
2025-03-17T14:59:57.5590447Z   /nix/store/kdrp6y7k352jb9ysjprzvmrlmiblz0jq-diffutils-3.10
2025-03-17T14:59:57.5591395Z   /nix/store/ns1n6nkv6bc5awyr1b57rl488r1g2djw-ed-1.21
2025-03-17T14:59:57.5592051Z   /nix/store/i4fn3frirjgrfsmwkbr4srfpry18x5dz-file-5.46
2025-03-17T14:59:57.5592690Z   /nix/store/cfd3hysxk7b4m584s539hzm2bc013lsg-findutils-4.10.0
2025-03-17T14:59:57.5593465Z   /nix/store/kz9cfpxf08fdsgxgh6zp1k1y5npsnjpr-gawk-5.3.1
2025-03-17T14:59:57.5594305Z   /nix/store/6kbrc4ca98srlfpgyaayl2q9zpg1gys6-gcc-14-20241116-lib
2025-03-17T14:59:57.5595173Z   /nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc
2025-03-17T14:59:57.5595972Z   /nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66
2025-03-17T14:59:57.5596751Z   /nix/store/wfwh733in3vb9gjqgjn1zgzbyar6hdym-gmp-with-cxx-6.3.0
2025-03-17T14:59:57.5597579Z   /nix/store/54jlh06dvn439jc4zaxm1x2xry1xinia-gnu-config-2024-01-01
2025-03-17T14:59:57.5598354Z   /nix/store/h3xhfhg0vv3k3hvkcwkmdg99r4zm9mcl-gnugrep-3.11
2025-03-17T14:59:57.5599060Z   /nix/store/zkman1hvq58ica17s06r9hq62k300c1v-gnumake-4.4.1
2025-03-17T14:59:57.5599748Z   /nix/store/l97jblhqk9ga2dl01ysd3wf51mwqcd6s-gnused-4.9
2025-03-17T14:59:57.5600419Z   /nix/store/j9gjzsbag34n3ic3yg4ra0p5yl8wcbhg-gnutar-1.35
2025-03-17T14:59:57.5601240Z   /nix/store/g9h265xkvsma74irj4389djs39k96d72-gzip-1.13
2025-03-17T14:59:57.5601887Z   /nix/store/6zy1hkwlwq9r97swjy616vf096dccrsr-jq-1.7.1
2025-03-17T14:59:57.5602534Z   /nix/store/134m2q047vsr9miwh5l227j7sh9jb130-jq-1.7.1-bin
2025-03-17T14:59:57.5603207Z   /nix/store/94yz5x26ssx2pqn7gamlngp306s8mz60-jq-1.7.1-dev
2025-03-17T14:59:57.5603950Z   /nix/store/9hscch9v5bx4nd4p4z8ik45g05kajql8-libidn2-2.3.7
2025-03-17T14:59:57.5604811Z   /nix/store/w522qnwdxzy6hhg723yzlds8xgiw4qqp-libunistring-1.3
2025-03-17T14:59:57.5605641Z   /nix/store/vylw9j593gj4pfw1j8c08w2xzfbn58m5-oniguruma-6.9.10-lib
2025-03-17T14:59:57.5606399Z   /nix/store/gkw3fwmfvn06gz7hh6vwdskh3s1lkvcv-patch-2.7.6
2025-03-17T14:59:57.5607099Z   /nix/store/qp4a5bxdck7c0w7l2mf47phhfk2nmscs-patchelf-0.15.0
2025-03-17T14:59:57.5607829Z   /nix/store/higkpdnlibqf6bacj2myf7mz69dlfbfw-pcre2-10.44
2025-03-17T14:59:57.5608635Z   /nix/store/w6932vp31s87sk2v8qsjxyz4cv2r5z4z-sta-unstable-2021-11-30
2025-03-17T14:59:57.5609455Z   /nix/store/ljim75lczhmxs6vb5yyfcp9bvwblbqms-stdenv-linux
2025-03-17T14:59:57.5610412Z   /nix/store/x604hxrmd9ck0irksbd3ilfnygc98x7a-update-autotools-gnu-config-scripts-hook
2025-03-17T14:59:57.5611663Z   /nix/store/4vm6fj41qg4b4m99zlklvcxwfg6jvrja-xgcc-14-20241116-libgcc
2025-03-17T14:59:57.5612432Z   /nix/store/5f9d9sh15sk3xw80cbx8m5aiiqn0g3nw-xz-5.6.4
2025-03-17T14:59:57.5613427Z   /nix/store/7w6d3dwm5zs6vn37wmsbi0szvx0w98gy-xz-5.6.4-bin
2025-03-17T14:59:57.5614159Z   /nix/store/mn3p4hf44iwkijkwjpbsjs82bwg1xfap-zlib-1.3.1
2025-03-17T14:59:57.5675734Z copying path '/nix/store/2kgif7n5hi16qhkrnjnv5swnq9aq3qhj-gcc-14-20241116-libgcc' from 'https://cache.nixos.org'...
2025-03-17T14:59:57.5678039Z copying path '/nix/store/54jlh06dvn439jc4zaxm1x2xry1xinia-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
2025-03-17T14:59:57.5680723Z copying path '/nix/store/4vm6fj41qg4b4m99zlklvcxwfg6jvrja-xgcc-14-20241116-libgcc' from 'https://cache.nixos.org'...
2025-03-17T14:59:57.5683563Z copying path '/nix/store/w522qnwdxzy6hhg723yzlds8xgiw4qqp-libunistring-1.3' from 'https://cache.nixos.org'...
2025-03-17T14:59:57.5769391Z copying path '/nix/store/x604hxrmd9ck0irksbd3ilfnygc98x7a-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
2025-03-17T14:59:57.6134438Z copying path '/nix/store/9hscch9v5bx4nd4p4z8ik45g05kajql8-libidn2-2.3.7' from 'https://cache.nixos.org'...
2025-03-17T14:59:57.6339168Z copying path '/nix/store/cmpyglinc9xl9pr4ymx8akl286ygl64x-glibc-2.40-66' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0204908Z copying path '/nix/store/4a6p9r823ih59vkhcznjznri9gan9565-attr-2.5.2' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0207391Z copying path '/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0208687Z copying path '/nix/store/kz9cfpxf08fdsgxgh6zp1k1y5npsnjpr-gawk-5.3.1' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0209948Z copying path '/nix/store/ns1n6nkv6bc5awyr1b57rl488r1g2djw-ed-1.21' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0211404Z copying path '/nix/store/6kbrc4ca98srlfpgyaayl2q9zpg1gys6-gcc-14-20241116-lib' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0214337Z copying path '/nix/store/fkrsaskxaa3jlxih84w5c7kward5gdkl-bzip2-1.0.8' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0218232Z copying path '/nix/store/vylw9j593gj4pfw1j8c08w2xzfbn58m5-oniguruma-6.9.10-lib' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0225650Z copying path '/nix/store/higkpdnlibqf6bacj2myf7mz69dlfbfw-pcre2-10.44' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0227091Z copying path '/nix/store/zkman1hvq58ica17s06r9hq62k300c1v-gnumake-4.4.1' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0228282Z copying path '/nix/store/5f9d9sh15sk3xw80cbx8m5aiiqn0g3nw-xz-5.6.4' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0229402Z copying path '/nix/store/l97jblhqk9ga2dl01ysd3wf51mwqcd6s-gnused-4.9' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0230720Z copying path '/nix/store/mn3p4hf44iwkijkwjpbsjs82bwg1xfap-zlib-1.3.1' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0327762Z copying path '/nix/store/2dc40slfyaxqmap48ji88c6p3mgbl7vn-acl-2.3.2' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0359344Z copying path '/nix/store/p406mc3r448lfrl0qgqm4cg8qax7jw5v-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0386359Z copying path '/nix/store/gkw3fwmfvn06gz7hh6vwdskh3s1lkvcv-patch-2.7.6' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0482088Z copying path '/nix/store/i4fn3frirjgrfsmwkbr4srfpry18x5dz-file-5.46' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0743799Z copying path '/nix/store/6zy1hkwlwq9r97swjy616vf096dccrsr-jq-1.7.1' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0745107Z copying path '/nix/store/g9h265xkvsma74irj4389djs39k96d72-gzip-1.13' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0822497Z copying path '/nix/store/7w6d3dwm5zs6vn37wmsbi0szvx0w98gy-xz-5.6.4-bin' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.0894826Z copying path '/nix/store/j9gjzsbag34n3ic3yg4ra0p5yl8wcbhg-gnutar-1.35' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.1067483Z copying path '/nix/store/h3xhfhg0vv3k3hvkcwkmdg99r4zm9mcl-gnugrep-3.11' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.1134501Z copying path '/nix/store/134m2q047vsr9miwh5l227j7sh9jb130-jq-1.7.1-bin' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.1256628Z copying path '/nix/store/94yz5x26ssx2pqn7gamlngp306s8mz60-jq-1.7.1-dev' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.2189851Z copying path '/nix/store/wfwh733in3vb9gjqgjn1zgzbyar6hdym-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.2191837Z copying path '/nix/store/qp4a5bxdck7c0w7l2mf47phhfk2nmscs-patchelf-0.15.0' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.2193249Z copying path '/nix/store/w6932vp31s87sk2v8qsjxyz4cv2r5z4z-sta-unstable-2021-11-30' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.2410012Z copying path '/nix/store/vz67zaqyfln2jcqwar682kdlrxfx9vq1-coreutils-9.6' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.2779805Z copying path '/nix/store/kdrp6y7k352jb9ysjprzvmrlmiblz0jq-diffutils-3.10' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.2781505Z copying path '/nix/store/cfd3hysxk7b4m584s539hzm2bc013lsg-findutils-4.10.0' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.3234673Z copying path '/nix/store/ljim75lczhmxs6vb5yyfcp9bvwblbqms-stdenv-linux' from 'https://cache.nixos.org'...
2025-03-17T14:59:58.3715494Z building '/nix/store/jly50n99p284l155p4nhdjgh96ahybgf-combined-result.drv'...
2025-03-17T15:00:08.6022932Z /nix/store/kby3lnljfcwym1rjs2amcq6mc0fp3mpg-combined-result
2025-03-17T15:00:08.6247745Z ##[group]Run actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1
2025-03-17T15:00:08.6248155Z with:
2025-03-17T15:00:08.6248335Z   name: result
2025-03-17T15:00:08.6248549Z   path: prResult/*
2025-03-17T15:00:08.6248752Z   if-no-files-found: warn
2025-03-17T15:00:08.6248968Z   compression-level: 6
2025-03-17T15:00:08.6249169Z   overwrite: false
2025-03-17T15:00:08.6249370Z   include-hidden-files: false
2025-03-17T15:00:08.6249631Z env:
2025-03-17T15:00:08.6249817Z   TMPDIR: /home/runner/work/_temp
2025-03-17T15:00:08.6250042Z ##[endgroup]
2025-03-17T15:00:08.8365745Z With the provided path, there will be 2 files uploaded
2025-03-17T15:00:08.8370829Z Artifact name is valid!
2025-03-17T15:00:08.8372355Z Root directory input is valid!
2025-03-17T15:00:08.9939955Z Beginning upload of artifact content to blob storage
2025-03-17T15:00:10.0726018Z Uploaded bytes 8388608
2025-03-17T15:00:10.1705769Z Uploaded bytes 10766881
2025-03-17T15:00:10.1917413Z Finished uploading artifact content to blob storage!
2025-03-17T15:00:10.1921340Z SHA256 hash of uploaded artifact zip is a891899eb3d2aa0d96d77cb90e8beaf4f30a5f5e1b95dc6ab26e908b834220ad
2025-03-17T15:00:10.1923006Z Finalizing artifact upload
2025-03-17T15:00:10.2645094Z Artifact result.zip successfully finalized. Artifact ID 2765446453
2025-03-17T15:00:10.2646408Z Artifact result has been successfully uploaded! Final size is 10766881 bytes. Artifact ID is 2765446453
2025-03-17T15:00:10.2653654Z Artifact download URL: https://github.com/NixOS/nixpkgs/actions/runs/13902550599/artifacts/2765446453
2025-03-17T15:00:10.2812785Z ##[group]Run # Get the latest eval.yml workflow run for the PR's target commit
2025-03-17T15:00:10.2813314Z [36;1m# Get the latest eval.yml workflow run for the PR's target commit[0m
2025-03-17T15:00:10.2813807Z [36;1mif ! run=$(gh api --method GET /repos/"$REPOSITORY"/actions/workflows/eval.yml/runs \[0m
2025-03-17T15:00:10.2814236Z [36;1m  -f head_sha="$TARGET_SHA" -f event=push \[0m
2025-03-17T15:00:10.2814582Z [36;1m  --jq '.workflow_runs | sort_by(.run_started_at) | .[-1]') \[0m
2025-03-17T15:00:10.2814900Z [36;1m  || [[ -z "$run" ]]; then[0m
2025-03-17T15:00:10.2815282Z [36;1m  echo "Could not find an eval.yml workflow run for $TARGET_SHA, cannot make comparison"[0m
2025-03-17T15:00:10.2815685Z [36;1m  exit 1[0m
2025-03-17T15:00:10.2815871Z [36;1mfi[0m
2025-03-17T15:00:10.2816111Z [36;1mecho "Comparing against $(jq .html_url <<< "$run")"[0m
2025-03-17T15:00:10.2816423Z [36;1mrunId=$(jq .id <<< "$run")[0m
2025-03-17T15:00:10.2816781Z [36;1mconclusion=$(jq -r .conclusion <<< "$run")[0m
2025-03-17T15:00:10.2817051Z [36;1m[0m
2025-03-17T15:00:10.2817292Z [36;1mwhile [[ "$conclusion" == null || "$conclusion" == "" ]]; do[0m
2025-03-17T15:00:10.2817696Z [36;1m  echo "Workflow not done, waiting 10 seconds before checking again"[0m
2025-03-17T15:00:10.2818029Z [36;1m  sleep 10[0m
2025-03-17T15:00:10.2818385Z [36;1m  conclusion=$(gh api /repos/"$REPOSITORY"/actions/runs/"$runId" --jq '.conclusion')[0m
2025-03-17T15:00:10.2818764Z [36;1mdone[0m
2025-03-17T15:00:10.2818936Z [36;1m[0m
2025-03-17T15:00:10.2819144Z [36;1mif [[ "$conclusion" != "success" ]]; then[0m
2025-03-17T15:00:10.2819740Z [36;1m  echo "Workflow was not successful (conclusion: $conclusion), cannot make comparison"[0m
2025-03-17T15:00:10.2820122Z [36;1m  exit 1[0m
2025-03-17T15:00:10.2820301Z [36;1mfi[0m
2025-03-17T15:00:10.2820470Z [36;1m[0m
2025-03-17T15:00:10.2820681Z [36;1mecho "targetRunId=$runId" >> "$GITHUB_OUTPUT"[0m
2025-03-17T15:00:10.2867548Z shell: /usr/bin/bash -e {0}
2025-03-17T15:00:10.2867780Z env:
2025-03-17T15:00:10.2867962Z   TMPDIR: /home/runner/work/_temp
2025-03-17T15:00:10.2868216Z   REPOSITORY: NixOS/nixpkgs
2025-03-17T15:00:10.2868487Z   TARGET_SHA: bf2052cbf49a963cc0a2372a723bea167deebe05
2025-03-17T15:00:10.2868928Z   GH_TOKEN: ***
2025-03-17T15:00:10.2869125Z ##[endgroup]
2025-03-17T15:00:11.0841509Z Comparing against "https://github.com/NixOS/nixpkgs/actions/runs/13902459124"
2025-03-17T15:00:11.0984138Z ##[group]Run actions/download-artifact@v4
2025-03-17T15:00:11.0984428Z with:
2025-03-17T15:00:11.0984598Z   name: result
2025-03-17T15:00:11.0984793Z   path: targetResult
2025-03-17T15:00:11.0985185Z   github-token: ***
2025-03-17T15:00:11.0985390Z   run-id: 13902459124
2025-03-17T15:00:11.0985597Z   merge-multiple: false
2025-03-17T15:00:11.0985805Z   repository: NixOS/nixpkgs
2025-03-17T15:00:11.0986012Z env:
2025-03-17T15:00:11.0986195Z   TMPDIR: /home/runner/work/_temp
2025-03-17T15:00:11.0986425Z ##[endgroup]
2025-03-17T15:00:11.2880295Z Downloading single artifact
2025-03-17T15:00:11.4884260Z Preparing to download the following artifacts:
2025-03-17T15:00:11.4884856Z - result (ID: 2765408632, Size: 10766710)
2025-03-17T15:00:11.4961180Z Downloading artifact '2765408632' from 'NixOS/nixpkgs'
2025-03-17T15:00:11.5581879Z Redirecting to blob download url: https://productionresultssa4.blob.core.windows.net/actions-results/e1519d90-c501-48e5-a33e-d13d6b421bdd/workflow-job-run-0045cb27-c62f-5d66-4040-1df2992a9785/artifacts/f6a214f7a5fcda0c2cee9660b7fc29f5649e3c68aad48e20e950137c98913a68.zip
2025-03-17T15:00:11.5584194Z Starting download of artifact to: /home/runner/work/nixpkgs/nixpkgs/targetResult
2025-03-17T15:00:11.6537676Z (node:2765) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
2025-03-17T15:00:11.6539238Z (Use `node --trace-deprecation ...` to show where the warning was created)
2025-03-17T15:00:11.9514750Z Artifact download completed successfully.
2025-03-17T15:00:11.9515270Z Total of 1 artifact(s) downloaded
2025-03-17T15:00:11.9524135Z Download artifact has finished successfully
2025-03-17T15:00:11.9693925Z ##[group]Run git -C nixpkgs worktree add ../target bf2052cbf49a963cc0a2372a723bea167deebe05
2025-03-17T15:00:11.9694670Z [36;1mgit -C nixpkgs worktree add ../target bf2052cbf49a963cc0a2372a723bea167deebe05[0m
2025-03-17T15:00:11.9695169Z [36;1mgit -C nixpkgs diff --name-only bf2052cbf49a963cc0a2372a723bea167deebe05 \[0m
2025-03-17T15:00:11.9695635Z [36;1m  | jq --raw-input --slurp 'split("\n")[:-1]' > touched-files.json[0m
2025-03-17T15:00:11.9695980Z [36;1m[0m
2025-03-17T15:00:11.9696229Z [36;1m# Use the target branch to get accurate maintainer info[0m
2025-03-17T15:00:11.9696570Z [36;1mnix-build target/ci -A eval.compare \[0m
2025-03-17T15:00:11.9696880Z [36;1m  --arg beforeResultDir ./targetResult \[0m
2025-03-17T15:00:11.9697204Z [36;1m  --arg afterResultDir ./prResult \[0m
2025-03-17T15:00:11.9697562Z [36;1m  --arg touchedFilesJson ./touched-files.json \[0m
2025-03-17T15:00:11.9697867Z [36;1m  -o comparison[0m
2025-03-17T15:00:11.9698075Z [36;1m[0m
2025-03-17T15:00:11.9698386Z [36;1mcat comparison/step-summary.md >> "$GITHUB_STEP_SUMMARY"[0m
2025-03-17T15:00:11.9745792Z shell: /usr/bin/bash -e {0}
2025-03-17T15:00:11.9746031Z env:
2025-03-17T15:00:11.9746228Z   TMPDIR: /home/runner/work/_temp
2025-03-17T15:00:11.9746472Z ##[endgroup]
2025-03-17T15:00:11.9829646Z Preparing worktree (detached HEAD bf2052cbf)
2025-03-17T15:00:13.0565295Z Updating files:  32% (15377/46809)
2025-03-17T15:00:13.0915242Z Updating files:  33% (15447/46809)
2025-03-17T15:00:13.1254711Z Updating files:  34% (15916/46809)
2025-03-17T15:00:13.1586808Z Updating files:  35% (16384/46809)
2025-03-17T15:00:13.2131421Z Updating files:  36% (16852/46809)
2025-03-17T15:00:13.2488288Z Updating files:  37% (17320/46809)
2025-03-17T15:00:13.2807964Z Updating files:  38% (17788/46809)
2025-03-17T15:00:13.3143217Z Updating files:  39% (18256/46809)
2025-03-17T15:00:13.3475140Z Updating files:  40% (18724/46809)
2025-03-17T15:00:13.3821904Z Updating files:  41% (19192/46809)
2025-03-17T15:00:13.4137669Z Updating files:  42% (19660/46809)
2025-03-17T15:00:13.4464434Z Updating files:  43% (20128/46809)
2025-03-17T15:00:13.4804823Z Updating files:  44% (20596/46809)
2025-03-17T15:00:13.5728942Z Updating files:  45% (21065/46809)
2025-03-17T15:00:13.6051604Z Updating files:  46% (21533/46809)
2025-03-17T15:00:13.6380034Z Updating files:  47% (22001/46809)
2025-03-17T15:00:13.6713771Z Updating files:  48% (22469/46809)
2025-03-17T15:00:13.7046382Z Updating files:  49% (22937/46809)
2025-03-17T15:00:13.7373377Z Updating files:  50% (23405/46809)
2025-03-17T15:00:13.7710742Z Updating files:  51% (23873/46809)
2025-03-17T15:00:13.8041975Z Updating files:  52% (24341/46809)
2025-03-17T15:00:13.8369293Z Updating files:  53% (24809/46809)
2025-03-17T15:00:13.9241738Z Updating files:  54% (25277/46809)
2025-03-17T15:00:13.9557440Z Updating files:  55% (25745/46809)
2025-03-17T15:00:13.9889474Z Updating files:  56% (26214/46809)
2025-03-17T15:00:14.0209746Z Updating files:  57% (26682/46809)
2025-03-17T15:00:14.0518363Z Updating files:  58% (27150/46809)
2025-03-17T15:00:14.0547104Z Updating files:  58% (27574/46809)
2025-03-17T15:00:14.0975359Z Updating files:  59% (27618/46809)
2025-03-17T15:00:14.1257849Z Updating files:  60% (28086/46809)
2025-03-17T15:00:14.1596853Z Updating files:  61% (28554/46809)
2025-03-17T15:00:14.1885514Z Updating files:  62% (29022/46809)
2025-03-17T15:00:14.2504087Z Updating files:  63% (29490/46809)
2025-03-17T15:00:14.2766772Z Updating files:  64% (29958/46809)
2025-03-17T15:00:14.3037759Z Updating files:  65% (30426/46809)
2025-03-17T15:00:14.4145518Z Updating files:  66% (30894/46809)
2025-03-17T15:00:14.4457199Z Updating files:  67% (31363/46809)
2025-03-17T15:00:14.4770235Z Updating files:  68% (31831/46809)
2025-03-17T15:00:14.5094744Z Updating files:  69% (32299/46809)
2025-03-17T15:00:14.5463308Z Updating files:  70% (32767/46809)
2025-03-17T15:00:14.5830171Z Updating files:  71% (33235/46809)
2025-03-17T15:00:14.6204565Z Updating files:  72% (33703/46809)
2025-03-17T15:00:14.6560690Z Updating files:  73% (34171/46809)
2025-03-17T15:00:14.6924762Z Updating files:  74% (34639/46809)
2025-03-17T15:00:14.7796358Z Updating files:  75% (35107/46809)
2025-03-17T15:00:14.8163041Z Updating files:  76% (35575/46809)
2025-03-17T15:00:14.8521199Z Updating files:  77% (36043/46809)
2025-03-17T15:00:14.8882381Z Updating files:  78% (36512/46809)
2025-03-17T15:00:14.9243747Z Updating files:  79% (36980/46809)
2025-03-17T15:00:14.9609197Z Updating files:  80% (37448/46809)
2025-03-17T15:00:14.9984603Z Updating files:  81% (37916/46809)
2025-03-17T15:00:15.0345833Z Updating files:  82% (38384/46809)
2025-03-17T15:00:15.1063063Z Updating files:  83% (38852/46809)
2025-03-17T15:00:15.1278491Z Updating files:  83% (39046/46809)
2025-03-17T15:00:15.1642092Z Updating files:  84% (39320/46809)
2025-03-17T15:00:15.1991716Z Updating files:  85% (39788/46809)
2025-03-17T15:00:15.2345181Z Updating files:  86% (40256/46809)
2025-03-17T15:00:15.2701641Z Updating files:  87% (40724/46809)
2025-03-17T15:00:15.3265665Z Updating files:  88% (41192/46809)
2025-03-17T15:00:15.3562544Z Updating files:  89% (41661/46809)
2025-03-17T15:00:15.3802797Z Updating files:  90% (42129/46809)
2025-03-17T15:00:15.4082066Z Updating files:  91% (42597/46809)
2025-03-17T15:00:15.4376697Z Updating files:  92% (43065/46809)
2025-03-17T15:00:15.5350439Z Updating files:  93% (43533/46809)
2025-03-17T15:00:15.5632520Z Updating files:  94% (44001/46809)
2025-03-17T15:00:15.5921610Z Updating files:  95% (44469/46809)
2025-03-17T15:00:15.6171680Z Updating files:  96% (44937/46809)
2025-03-17T15:00:15.6465065Z Updating files:  97% (45405/46809)
2025-03-17T15:00:15.6755992Z Updating files:  98% (45873/46809)
2025-03-17T15:00:15.7311374Z Updating files:  99% (46341/46809)
2025-03-17T15:00:15.7312007Z Updating files: 100% (46809/46809)
2025-03-17T15:00:15.7312642Z Updating files: 100% (46809/46809), done.
2025-03-17T15:00:15.8085034Z HEAD is now at bf2052cbf just: 1.39.0 -> 1.40.0 (#390435)
2025-03-17T15:00:17.1384903Z error:
2025-03-17T15:00:17.1385932Z        … while calling the 'derivationStrict' builtin
2025-03-17T15:00:17.1386499Z          at <nix/derivation-internal.nix>:37:12:
2025-03-17T15:00:17.1386974Z            36|
2025-03-17T15:00:17.1388169Z            37|   strict = derivationStrict drvAttrs;
2025-03-17T15:00:17.1388851Z              |            ^
2025-03-17T15:00:17.1389385Z            38|
2025-03-17T15:00:17.1389660Z 
2025-03-17T15:00:17.1390077Z        … while evaluating derivation 'compare'
2025-03-17T15:00:17.1391934Z          whose name attribute is located at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/stdenv/generic/make-derivation.nix:375:7
2025-03-17T15:00:17.1393267Z 
2025-03-17T15:00:17.1393828Z        … while evaluating attribute 'buildCommand' of derivation 'compare'
2025-03-17T15:00:17.1395284Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/build-support/trivial-builders/default.nix:63:17:
2025-03-17T15:00:17.1396589Z            62|         enableParallelBuilding = true;
2025-03-17T15:00:17.1397320Z            63|         inherit buildCommand name;
2025-03-17T15:00:17.1398010Z              |                 ^
2025-03-17T15:00:17.1398639Z            64|         passAsFile = [ "buildCommand" ]
2025-03-17T15:00:17.1399159Z 
2025-03-17T15:00:17.1399451Z        … from call site
2025-03-17T15:00:17.1400396Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:94:5:
2025-03-17T15:00:17.1401439Z            93|     in
2025-03-17T15:00:17.1401826Z            94|     writeText "changed-paths.json" (
2025-03-17T15:00:17.1402242Z              |     ^
2025-03-17T15:00:17.1402576Z            95|       builtins.toJSON {
2025-03-17T15:00:17.1402850Z 
2025-03-17T15:00:17.1403083Z        … while calling 'writeText'
2025-03-17T15:00:17.1403930Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/build-support/trivial-builders/default.nix:134:21:
2025-03-17T15:00:17.1405035Z           133|   # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
2025-03-17T15:00:17.1406100Z           134|   writeText = name: text:
2025-03-17T15:00:17.1406512Z              |                     ^
2025-03-17T15:00:17.1407178Z           135|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
2025-03-17T15:00:17.1407736Z 
2025-03-17T15:00:17.1407994Z        … in the condition of the assert statement
2025-03-17T15:00:17.1408895Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/build-support/trivial-builders/default.nix:136:5:
2025-03-17T15:00:17.1410051Z           135|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
2025-03-17T15:00:17.1425163Z           136|     assert lib.assertMsg (lib.strings.isConvertibleWithToString text) ''
2025-03-17T15:00:17.1425637Z              |     ^
2025-03-17T15:00:17.1426198Z           137|       pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';
2025-03-17T15:00:17.1426690Z 
2025-03-17T15:00:17.1426860Z        … from call site
2025-03-17T15:00:17.1427351Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/build-support/trivial-builders/default.nix:136:12:
2025-03-17T15:00:17.1428050Z           135|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
2025-03-17T15:00:17.1428586Z           136|     assert lib.assertMsg (lib.strings.isConvertibleWithToString text) ''
2025-03-17T15:00:17.1429222Z              |            ^
2025-03-17T15:00:17.1429754Z           137|       pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';
2025-03-17T15:00:17.1430233Z 
2025-03-17T15:00:17.1430370Z        … while calling 'assertMsg'
2025-03-17T15:00:17.1430754Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/asserts.nix:39:21:
2025-03-17T15:00:17.1431419Z            38|   # TODO(Profpatsch): add tests that check stderr
2025-03-17T15:00:17.1431774Z            39|   assertMsg = pred: msg: pred || builtins.throw msg;
2025-03-17T15:00:17.1432078Z              |                     ^
2025-03-17T15:00:17.1432301Z            40|
2025-03-17T15:00:17.1432414Z 
2025-03-17T15:00:17.1432582Z        … in the left operand of the OR (||) operator
2025-03-17T15:00:17.1433005Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/asserts.nix:39:31:
2025-03-17T15:00:17.1433439Z            38|   # TODO(Profpatsch): add tests that check stderr
2025-03-17T15:00:17.1433782Z            39|   assertMsg = pred: msg: pred || builtins.throw msg;
2025-03-17T15:00:17.1434070Z              |                               ^
2025-03-17T15:00:17.1434308Z            40|
2025-03-17T15:00:17.1434412Z 
2025-03-17T15:00:17.1434525Z        … from call site
2025-03-17T15:00:17.1434993Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/build-support/trivial-builders/default.nix:136:27:
2025-03-17T15:00:17.1435668Z           135|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
2025-03-17T15:00:17.1436187Z           136|     assert lib.assertMsg (lib.strings.isConvertibleWithToString text) ''
2025-03-17T15:00:17.1436540Z              |                           ^
2025-03-17T15:00:17.1437132Z           137|       pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';
2025-03-17T15:00:17.1437612Z 
2025-03-17T15:00:17.1437752Z        … while calling anonymous lambda
2025-03-17T15:00:17.1438138Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2371:6:
2025-03-17T15:00:17.1438549Z          2370|     types = [ "null" "int" "float" "bool" ];
2025-03-17T15:00:17.1438817Z          2371|   in x:
2025-03-17T15:00:17.1439074Z              |      ^
2025-03-17T15:00:17.1439443Z          2372|     isStringLike x ||
2025-03-17T15:00:17.1439729Z 
2025-03-17T15:00:17.1440224Z        … in the left operand of the OR (||) operator
2025-03-17T15:00:17.1441069Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2373:27:
2025-03-17T15:00:17.1441741Z          2372|     isStringLike x ||
2025-03-17T15:00:17.1442159Z          2373|     elem (typeOf x) types ||
2025-03-17T15:00:17.1442567Z              |                           ^
2025-03-17T15:00:17.1443065Z          2374|     (isList x && lib.all isConvertibleWithToString x);
2025-03-17T15:00:17.1443457Z 
2025-03-17T15:00:17.1443728Z        … in the left operand of the OR (||) operator
2025-03-17T15:00:17.1444407Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2372:20:
2025-03-17T15:00:17.1445048Z          2371|   in x:
2025-03-17T15:00:17.1445376Z          2372|     isStringLike x ||
2025-03-17T15:00:17.1445762Z              |                    ^
2025-03-17T15:00:17.1446152Z          2373|     elem (typeOf x) types ||
2025-03-17T15:00:17.1446435Z 
2025-03-17T15:00:17.1446625Z        … from call site
2025-03-17T15:00:17.1447191Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2372:5:
2025-03-17T15:00:17.1447818Z          2371|   in x:
2025-03-17T15:00:17.1448132Z          2372|     isStringLike x ||
2025-03-17T15:00:17.1448497Z              |     ^
2025-03-17T15:00:17.1448820Z          2373|     elem (typeOf x) types ||
2025-03-17T15:00:17.1449093Z 
2025-03-17T15:00:17.1449315Z        … while calling 'isStringLike'
2025-03-17T15:00:17.1450163Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2395:18:
2025-03-17T15:00:17.1450780Z          2394|   */
2025-03-17T15:00:17.1512459Z          2395|   isStringLike = x:
2025-03-17T15:00:17.1512883Z              |                  ^
2025-03-17T15:00:17.1513271Z          2396|     isString x ||
2025-03-17T15:00:17.1513525Z 
2025-03-17T15:00:17.1513880Z        … in the left operand of the OR (||) operator
2025-03-17T15:00:17.1514632Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2398:17:
2025-03-17T15:00:17.1515305Z          2397|     isPath x ||
2025-03-17T15:00:17.1515691Z          2398|     x ? outPath ||
2025-03-17T15:00:17.1516071Z              |                 ^
2025-03-17T15:00:17.1516443Z          2399|     x ? __toString;
2025-03-17T15:00:17.1516696Z 
2025-03-17T15:00:17.1516987Z        … in the left operand of the OR (||) operator
2025-03-17T15:00:17.1517690Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2397:14:
2025-03-17T15:00:17.1518372Z          2396|     isString x ||
2025-03-17T15:00:17.1518747Z          2397|     isPath x ||
2025-03-17T15:00:17.1519110Z              |              ^
2025-03-17T15:00:17.1519470Z          2398|     x ? outPath ||
2025-03-17T15:00:17.1519728Z 
2025-03-17T15:00:17.1520008Z        … in the left operand of the OR (||) operator
2025-03-17T15:00:17.1520693Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2396:16:
2025-03-17T15:00:17.1521549Z          2395|   isStringLike = x:
2025-03-17T15:00:17.1521958Z          2396|     isString x ||
2025-03-17T15:00:17.1522320Z              |                ^
2025-03-17T15:00:17.1522685Z          2397|     isPath x ||
2025-03-17T15:00:17.1522921Z 
2025-03-17T15:00:17.1523175Z        … while calling the 'isString' builtin
2025-03-17T15:00:17.1523855Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/strings.nix:2396:5:
2025-03-17T15:00:17.1524520Z          2395|   isStringLike = x:
2025-03-17T15:00:17.1524918Z          2396|     isString x ||
2025-03-17T15:00:17.1525279Z              |     ^
2025-03-17T15:00:17.1525601Z          2397|     isPath x ||
2025-03-17T15:00:17.1525835Z 
2025-03-17T15:00:17.1526079Z        … while calling the 'toJSON' builtin
2025-03-17T15:00:17.1526744Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:95:7:
2025-03-17T15:00:17.1527437Z            94|     writeText "changed-paths.json" (
2025-03-17T15:00:17.1528151Z            95|       builtins.toJSON {
2025-03-17T15:00:17.1528555Z              |       ^
2025-03-17T15:00:17.1529019Z            96|         attrdiff = lib.mapAttrs (_: extractPackageNames) diffAttrs;
2025-03-17T15:00:17.1529434Z 
2025-03-17T15:00:17.1529693Z        … while evaluating attribute 'attrdiff'
2025-03-17T15:00:17.1530371Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:96:9:
2025-03-17T15:00:17.1531160Z            95|       builtins.toJSON {
2025-03-17T15:00:17.1531699Z            96|         attrdiff = lib.mapAttrs (_: extractPackageNames) diffAttrs;
2025-03-17T15:00:17.1532238Z              |         ^
2025-03-17T15:00:17.1532566Z            97|         inherit
2025-03-17T15:00:17.1532806Z 
2025-03-17T15:00:17.1533050Z        … while evaluating attribute 'added'
2025-03-17T15:00:17.1533354Z 
2025-03-17T15:00:17.1533596Z        … while calling 'extractPackageNames'
2025-03-17T15:00:17.1534250Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:90:5:
2025-03-17T15:00:17.1534918Z            89|   extractPackageNames =
2025-03-17T15:00:17.1535346Z            90|     packagePlatformPaths:
2025-03-17T15:00:17.1535743Z              |     ^
2025-03-17T15:00:17.1536075Z            91|     let
2025-03-17T15:00:17.1536272Z 
2025-03-17T15:00:17.1536462Z        … from call site
2025-03-17T15:00:17.1537005Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:94:5:
2025-03-17T15:00:17.1537620Z            93|     in
2025-03-17T15:00:17.1538346Z            94|     uniqueStrings (builtins.map (p: p.name) packagePlatformAttrs);
2025-03-17T15:00:17.1538908Z              |     ^
2025-03-17T15:00:17.1539210Z            95|
2025-03-17T15:00:17.1539386Z 
2025-03-17T15:00:17.1539606Z        … while calling 'uniqueStrings'
2025-03-17T15:00:17.1540240Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:4:19:
2025-03-17T15:00:17.1541166Z             3|   # Borrowed from https://github.com/NixOS/nixpkgs/pull/355616
2025-03-17T15:00:17.1541923Z             4|   uniqueStrings = list: builtins.attrNames (builtins.groupBy lib.id list);
2025-03-17T15:00:17.1542547Z              |                   ^
2025-03-17T15:00:17.1542911Z             5|
2025-03-17T15:00:17.1543092Z 
2025-03-17T15:00:17.1543347Z        … while calling the 'attrNames' builtin
2025-03-17T15:00:17.1544016Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:4:25:
2025-03-17T15:00:17.1544788Z             3|   # Borrowed from https://github.com/NixOS/nixpkgs/pull/355616
2025-03-17T15:00:17.1545548Z             4|   uniqueStrings = list: builtins.attrNames (builtins.groupBy lib.id list);
2025-03-17T15:00:17.1546154Z              |                         ^
2025-03-17T15:00:17.1546520Z             5|
2025-03-17T15:00:17.1546697Z 
2025-03-17T15:00:17.1546937Z        … while calling the 'groupBy' builtin
2025-03-17T15:00:17.1547572Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:4:45:
2025-03-17T15:00:17.1548346Z             3|   # Borrowed from https://github.com/NixOS/nixpkgs/pull/355616
2025-03-17T15:00:17.1549082Z             4|   uniqueStrings = list: builtins.attrNames (builtins.groupBy lib.id list);
2025-03-17T15:00:17.1549699Z              |                                             ^
2025-03-17T15:00:17.1550099Z             5|
2025-03-17T15:00:17.1550275Z 
2025-03-17T15:00:17.1550502Z        … while calling the 'map' builtin
2025-03-17T15:00:17.1551313Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:94:20:
2025-03-17T15:00:17.1551956Z            93|     in
2025-03-17T15:00:17.1552438Z            94|     uniqueStrings (builtins.map (p: p.name) packagePlatformAttrs);
2025-03-17T15:00:17.1553008Z              |                    ^
2025-03-17T15:00:17.1553367Z            95|
2025-03-17T15:00:17.1553542Z 
2025-03-17T15:00:17.1553731Z        … from call site
2025-03-17T15:00:17.1554298Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:92:30:
2025-03-17T15:00:17.1555118Z            91|     let
2025-03-17T15:00:17.1555819Z            92|       packagePlatformAttrs = convertToPackagePlatformAttrs (uniqueStrings packagePlatformPaths);
2025-03-17T15:00:17.1556605Z              |                              ^
2025-03-17T15:00:17.1557048Z            93|     in
2025-03-17T15:00:17.1557245Z 
2025-03-17T15:00:17.1557555Z        … while calling 'convertToPackagePlatformAttrs'
2025-03-17T15:00:17.1558268Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:68:5:
2025-03-17T15:00:17.1558970Z            67|   convertToPackagePlatformAttrs =
2025-03-17T15:00:17.1559450Z            68|     packagePlatformPaths:
2025-03-17T15:00:17.1559845Z              |     ^
2025-03-17T15:00:17.1560499Z            69|     builtins.filter (x: x != null) (builtins.map convertToPackagePlatformAttr packagePlatformPaths);
2025-03-17T15:00:17.1561304Z 
2025-03-17T15:00:17.1561551Z        … while calling the 'filter' builtin
2025-03-17T15:00:17.1562203Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:69:5:
2025-03-17T15:00:17.1562849Z            68|     packagePlatformPaths:
2025-03-17T15:00:17.1563564Z            69|     builtins.filter (x: x != null) (builtins.map convertToPackagePlatformAttr packagePlatformPaths);
2025-03-17T15:00:17.1564240Z              |     ^
2025-03-17T15:00:17.1564537Z            70|
2025-03-17T15:00:17.1564712Z 
2025-03-17T15:00:17.1564937Z        … while calling the 'map' builtin
2025-03-17T15:00:17.1565780Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:69:37:
2025-03-17T15:00:17.1566477Z            68|     packagePlatformPaths:
2025-03-17T15:00:17.1567185Z            69|     builtins.filter (x: x != null) (builtins.map convertToPackagePlatformAttr packagePlatformPaths);
2025-03-17T15:00:17.1567898Z              |                                     ^
2025-03-17T15:00:17.1568285Z            70|
2025-03-17T15:00:17.1568460Z 
2025-03-17T15:00:17.1568652Z        … from call site
2025-03-17T15:00:17.1569217Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:92:61:
2025-03-17T15:00:17.1569836Z            91|     let
2025-03-17T15:00:17.1570500Z            92|       packagePlatformAttrs = convertToPackagePlatformAttrs (uniqueStrings packagePlatformPaths);
2025-03-17T15:00:17.1571421Z              |                                                             ^
2025-03-17T15:00:17.1571840Z            93|     in
2025-03-17T15:00:17.1572042Z 
2025-03-17T15:00:17.1572285Z        … while calling 'uniqueStrings'
2025-03-17T15:00:17.1572908Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:4:19:
2025-03-17T15:00:17.1573664Z             3|   # Borrowed from https://github.com/NixOS/nixpkgs/pull/355616
2025-03-17T15:00:17.1574409Z             4|   uniqueStrings = list: builtins.attrNames (builtins.groupBy lib.id list);
2025-03-17T15:00:17.1575013Z              |                   ^
2025-03-17T15:00:17.1575378Z             5|
2025-03-17T15:00:17.1575562Z 
2025-03-17T15:00:17.1575808Z        … while calling the 'attrNames' builtin
2025-03-17T15:00:17.1576461Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:4:25:
2025-03-17T15:00:17.1577219Z             3|   # Borrowed from https://github.com/NixOS/nixpkgs/pull/355616
2025-03-17T15:00:17.1577944Z             4|   uniqueStrings = list: builtins.attrNames (builtins.groupBy lib.id list);
2025-03-17T15:00:17.1578557Z              |                         ^
2025-03-17T15:00:17.1578951Z             5|
2025-03-17T15:00:17.1579126Z 
2025-03-17T15:00:17.1579365Z        … while calling the 'groupBy' builtin
2025-03-17T15:00:17.1580005Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:4:45:
2025-03-17T15:00:17.1580757Z             3|   # Borrowed from https://github.com/NixOS/nixpkgs/pull/355616
2025-03-17T15:00:17.1581785Z             4|   uniqueStrings = list: builtins.attrNames (builtins.groupBy lib.id list);
2025-03-17T15:00:17.1582621Z              |                                             ^
2025-03-17T15:00:17.1583045Z             5|
2025-03-17T15:00:17.1583224Z 
2025-03-17T15:00:17.1583426Z        … from call site
2025-03-17T15:00:17.1584049Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:110:15:
2025-03-17T15:00:17.1584717Z           109|     old: new: {
2025-03-17T15:00:17.1585126Z           110|       added = filterKeys (n: _: !(old ? ${n})) new;
2025-03-17T15:00:17.1585575Z              |               ^
2025-03-17T15:00:17.1586024Z           111|       removed = filterKeys (n: _: !(new ? ${n})) old;
2025-03-17T15:00:17.1586390Z 
2025-03-17T15:00:17.1586623Z        … while calling 'filterKeys'
2025-03-17T15:00:17.1587279Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:107:26:
2025-03-17T15:00:17.1587937Z           106|     let
2025-03-17T15:00:17.1588456Z           107|       filterKeys = cond: attrs: lib.attrNames (lib.filterAttrs cond attrs);
2025-03-17T15:00:17.1589081Z              |                          ^
2025-03-17T15:00:17.1589476Z           108|     in
2025-03-17T15:00:17.1589687Z 
2025-03-17T15:00:17.1589946Z        … while calling the 'attrNames' builtin
2025-03-17T15:00:17.1590641Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:107:33:
2025-03-17T15:00:17.1591465Z           106|     let
2025-03-17T15:00:17.1591995Z           107|       filterKeys = cond: attrs: lib.attrNames (lib.filterAttrs cond attrs);
2025-03-17T15:00:17.1592876Z              |                                 ^
2025-03-17T15:00:17.1593309Z           108|     in
2025-03-17T15:00:17.1593514Z 
2025-03-17T15:00:17.1593736Z        … from call site
2025-03-17T15:00:17.1594345Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/utils.nix:107:48:
2025-03-17T15:00:17.1594962Z           106|     let
2025-03-17T15:00:17.1595500Z           107|       filterKeys = cond: attrs: lib.attrNames (lib.filterAttrs cond attrs);
2025-03-17T15:00:17.1596156Z              |                                                ^
2025-03-17T15:00:17.1596593Z           108|     in
2025-03-17T15:00:17.1596791Z 
2025-03-17T15:00:17.1597037Z        … while calling 'filterAttrs'
2025-03-17T15:00:17.1597706Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/attrsets.nix:646:5:
2025-03-17T15:00:17.1598374Z           645|     pred:
2025-03-17T15:00:17.1598724Z           646|     set:
2025-03-17T15:00:17.1599062Z              |     ^
2025-03-17T15:00:17.1599613Z           647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
2025-03-17T15:00:17.1600090Z 
2025-03-17T15:00:17.1600371Z        … while calling the 'removeAttrs' builtin
2025-03-17T15:00:17.1601253Z          at /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/lib/attrsets.nix:647:5:
2025-03-17T15:00:17.1601967Z           646|     set:
2025-03-17T15:00:17.1602548Z           647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
2025-03-17T15:00:17.1603213Z              |     ^
2025-03-17T15:00:17.1603555Z           648|
2025-03-17T15:00:17.1603739Z 
2025-03-17T15:00:17.1603957Z        … from call site
2025-03-17T15:00:17.1604587Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:76:16:
2025-03-17T15:00:17.1605363Z            75|   beforeAttrs = getAttrs beforeResultDir;
2025-03-17T15:00:17.1605894Z            76|   afterAttrs = getAttrs afterResultDir;
2025-03-17T15:00:17.1606155Z              |                ^
2025-03-17T15:00:17.1606361Z            77|
2025-03-17T15:00:17.1606463Z 
2025-03-17T15:00:17.1606594Z        … while calling 'getAttrs'
2025-03-17T15:00:17.1606954Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:74:14:
2025-03-17T15:00:17.1607318Z            73|
2025-03-17T15:00:17.1607623Z            74|   getAttrs = dir: builtins.fromJSON (builtins.readFile "${dir}/outpaths.json");
2025-03-17T15:00:17.1607981Z              |              ^
2025-03-17T15:00:17.1608410Z            75|   beforeAttrs = getAttrs beforeResultDir;
2025-03-17T15:00:17.1608607Z 
2025-03-17T15:00:17.1608746Z        … while calling the 'fromJSON' builtin
2025-03-17T15:00:17.1609182Z          at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:74:19:
2025-03-17T15:00:17.1609746Z            73|
2025-03-17T15:00:17.1610160Z            74|   getAttrs = dir: builtins.fromJSON (builtins.readFile "${dir}/outpaths.json");
2025-03-17T15:00:17.1610758Z              |                   ^
2025-03-17T15:00:17.1611550Z            75|   beforeAttrs = getAttrs beforeResultDir;
2025-03-17T15:00:17.1612026Z 
2025-03-17T15:00:17.1612463Z        … while evaluating the first argument passed to builtins.fromJSON
2025-03-17T15:00:17.1613064Z 
2025-03-17T15:00:17.1613216Z        error: the string '{
2025-03-17T15:00:17.1613859Z          "AMB-plugins.aarch64-linux": {
2025-03-17T15:00:17.1614555Z            "out": "/nix/store/faw59ba5p6h4b177n8q2ilb3hlm7xlc2-AMB-plugins-0.8.1"
2025-03-17T15:00:17.1615401Z          },
                                      ....
2025-03-17T15:00:32.4771969Z          "zzuf.aarch64-linux": {
2025-03-17T15:00:32.4772131Z            "out": "/nix/store/bqvm1h7jfd8smgnjc1v1gpmbwdgvwy5g-zzuf-0.15"
2025-03-17T15:00:32.4772196Z          },
2025-03-17T15:00:32.4772283Z          "zzuf.x86_64-linux": {
2025-03-17T15:00:32.4772439Z            "out": "/nix/store/6qs4lnmzn1qlr3smqqxnmhnrcdcfiv6a-zzuf-0.15"
2025-03-17T15:00:32.4772508Z          }
2025-03-17T15:00:32.4772580Z        }
2025-03-17T15:00:32.4772823Z        ' is not allowed to refer to a store path (such as '134m2q047vsr9miwh5l227j7sh9jb130-jq-1.7.1-bin')
2025-03-17T15:00:32.4783533Z ##[error]Process completed with exit code 1.
2025-03-17T15:00:32.4854942Z Post job cleanup.
2025-03-17T15:00:32.5783439Z [command]/usr/bin/git version
2025-03-17T15:00:32.5827384Z git version 2.48.1
2025-03-17T15:00:32.5869923Z Temporarily overriding HOME='/home/runner/work/_temp/e2f15f76-c67c-42fb-befb-703a789e56c8' before making global git config changes
2025-03-17T15:00:32.5870473Z Adding repository directory to the temporary git global config as a safe directory
2025-03-17T15:00:32.5875316Z [command]/usr/bin/git config --global --add safe.directory /home/runner/work/nixpkgs/nixpkgs/nixpkgs
2025-03-17T15:00:32.5909255Z [command]/usr/bin/git config --local --name-only --get-regexp core\.sshCommand
2025-03-17T15:00:32.5942203Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'core\.sshCommand' && git config --local --unset-all 'core.sshCommand' || :"
2025-03-17T15:00:32.6282860Z [command]/usr/bin/git config --local --name-only --get-regexp http\.https\:\/\/github\.com\/\.extraheader
2025-03-17T15:00:32.6305475Z http.https://github.com/.extraheader
2025-03-17T15:00:32.6317789Z [command]/usr/bin/git config --local --unset-all http.https://github.com/.extraheader
2025-03-17T15:00:32.6350294Z [command]/usr/bin/git submodule foreach --recursive sh -c "git config --local --name-only --get-regexp 'http\.https\:\/\/github\.com\/\.extraheader' && git config --local --unset-all 'http.https://github.com/.extraheader' || :"
2025-03-17T15:00:32.6777183Z Evaluate and set job outputs
2025-03-17T15:00:32.6781754Z Set output 'targetRunId'
2025-03-17T15:00:32.6783690Z Cleaning up orphan processes
```
